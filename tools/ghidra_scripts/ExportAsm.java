// Export authentic bare x86-32 disassembly from Ghidra for functions listed in a TSV manifest.
// Manifest columns (tab-separated, UTF-8, no header): address<TAB>name<TAB>output_path
// @category LF2

import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.Address;
import ghidra.program.model.address.AddressSpace;
import ghidra.program.model.listing.CodeUnitFormat;
import ghidra.program.model.listing.Data;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.Instruction;
import ghidra.program.model.listing.InstructionIterator;
import ghidra.program.model.listing.Listing;
import ghidra.program.model.mem.Memory;
import ghidra.program.model.mem.MemoryAccessException;
import ghidra.program.model.symbol.Reference;
import ghidra.program.model.symbol.Symbol;
import ghidra.program.model.symbol.SymbolTable;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.List;

public class ExportAsm extends GhidraScript {

    private static final int MAX_BYTES_COLUMN = 24;
    private static final int MAX_STRING_PROBE = 64;

    @Override
    protected void run() throws Exception {
        String[] args = getScriptArgs();
        if (args.length < 1) {
            throw new IllegalArgumentException("Usage: ExportAsm.java <manifest.tsv>");
        }

        Path manifestPath = Paths.get(args[0]);
        if (!Files.isRegularFile(manifestPath)) {
            throw new IllegalArgumentException("Manifest file not found: " + manifestPath);
        }

        Listing listing = currentProgram.getListing();
        SymbolTable symbolTable = currentProgram.getSymbolTable();
        Memory memory = currentProgram.getMemory();
        AddressSpace defaultSpace = currentProgram.getAddressFactory().getDefaultAddressSpace();
        CodeUnitFormat format = CodeUnitFormat.DEFAULT;

        int exported = 0;
        int failed = 0;

        try (BufferedReader reader = Files.newBufferedReader(manifestPath, StandardCharsets.UTF_8)) {
            String line;
            while ((line = reader.readLine()) != null) {
                if (line.isEmpty() || line.startsWith("#")) {
                    continue;
                }
                String[] parts = line.split("\t", 3);
                if (parts.length < 3) {
                    printerr("[ExportAsm] Skipping malformed manifest row: " + line);
                    failed++;
                    continue;
                }

                String addrText = parts[0].trim();
                String logicalName = parts[1].trim();
                Path outPath = Paths.get(parts[2].trim());

                Address addr = parseHexAddress(defaultSpace, addrText);
                Function func = getFunctionAt(addr);
                if (func == null) {
                    disassemble(addr);
                    createFunction(addr, null);
                    func = getFunctionAt(addr);
                }

                if (func == null) {
                    printerr("[ExportAsm] Failed to locate or create function at " + addrText + " (" + logicalName + ")");
                    failed++;
                    continue;
                }

                try {
                    writeFunctionAsm(outPath, addr, logicalName, func, listing, symbolTable, memory, format);
                    exported++;
                } catch (IOException ex) {
                    printerr("[ExportAsm] Write error for " + addrText + " -> " + outPath + ": " + ex.getMessage());
                    failed++;
                }
            }
        }

        println("[ExportAsm] Exported " + exported + " function(s), failed " + failed + ".");
        if (failed > 0) {
            throw new IllegalStateException("ExportAsm failed for " + failed + " function(s).");
        }
    }

    private Address parseHexAddress(AddressSpace space, String text) {
        String clean = text;
        if (clean.startsWith("0x") || clean.startsWith("0X")) {
            clean = clean.substring(2);
        }
        return space.getAddress(Long.parseUnsignedLong(clean, 16));
    }

    private void writeFunctionAsm(
        Path outPath,
        Address entry,
        String logicalName,
        Function func,
        Listing listing,
        SymbolTable symbolTable,
        Memory memory,
        CodeUnitFormat format
    ) throws IOException {
        Path parent = outPath.getParent();
        if (parent != null) {
            Files.createDirectories(parent);
        }

        long bodySize = func.getBody().getNumAddresses();
        String entryHex = String.format("0x%08x", entry.getOffset());

        StringBuilder sb = new StringBuilder(4096);
        sb.append("; Function: ").append(logicalName).append(" (").append(func.getName()).append(")\n");
        sb.append("; Entry: ").append(entryHex).append('\n');
        sb.append("; Size: ").append(bodySize).append(" bytes\n\n");

        InstructionIterator it = listing.getInstructions(func.getBody(), true);
        int instCount = 0;
        while (it.hasNext() && !monitor.isCancelled()) {
            Instruction inst = it.next();
            instCount++;
            Address instAddr = inst.getAddress();

            Symbol[] symbols = symbolTable.getSymbols(instAddr);
            for (Symbol sym : symbols) {
                String symName = sym.getName();
                if (symName != null && !symName.isEmpty()) {
                    sb.append(symName).append(":\n");
                }
            }

            String addrCol = String.format("%08x", instAddr.getOffset());
            String bytesCol;
            try {
                bytesCol = formatBytes(inst.getBytes());
            } catch (MemoryAccessException ex) {
                bytesCol = "??";
            }
            String repr = format.getRepresentationString(inst);

            sb.append(addrCol).append("  ");
            sb.append(padRight(bytesCol, MAX_BYTES_COLUMN)).append("  ");
            sb.append(repr);

            String comment = buildRefComment(inst, listing, symbolTable, memory);
            if (!comment.isEmpty()) {
                sb.append("  ; ").append(comment);
            }
            sb.append('\n');
        }

        if (instCount == 0) {
            throw new IOException("Function body contains 0 decoded instructions at " + entryHex);
        }

        try (BufferedWriter writer = Files.newBufferedWriter(outPath, StandardCharsets.UTF_8)) {
            writer.write(sb.toString());
        }
    }

    private String formatBytes(byte[] bytes) {
        StringBuilder b = new StringBuilder(bytes.length * 2);
        for (byte value : bytes) {
            b.append(String.format("%02x", value & 0xff));
        }
        return b.toString();
    }

    private String padRight(String value, int width) {
        if (value.length() >= width) {
            return value;
        }
        StringBuilder b = new StringBuilder(width);
        b.append(value);
        for (int i = value.length(); i < width; i++) {
            b.append(' ');
        }
        return b.toString();
    }

    private String buildRefComment(
        Instruction inst,
        Listing listing,
        SymbolTable symbolTable,
        Memory memory
    ) {
        Reference[] refs = inst.getReferencesFrom();
        if (refs == null || refs.length == 0) {
            return "";
        }

        List<String> notes = new ArrayList<>();
        for (Reference ref : refs) {
            if (ref.isStackReference()) {
                continue;
            }
            Address toAddr = ref.getToAddress();
            if (toAddr == null || !toAddr.isMemoryAddress()) {
                continue;
            }

            Symbol primary = symbolTable.getPrimarySymbol(toAddr);
            if (primary != null) {
                String symName = primary.getName();
                if (symName != null && !symName.isEmpty() && !symName.startsWith("LAB_")) {
                    addUnique(notes, symName);
                }
            }

            Data data = listing.getDefinedDataAt(toAddr);
            if (data != null && data.hasStringValue()) {
                Object val = data.getValue();
                if (val != null) {
                    addUnique(notes, "str=\"" + escapeSingleLine(val.toString()) + "\"");
                    continue;
                }
            }

            if (ref.getReferenceType().isData() && memory.contains(toAddr)) {
                String probed = probeAsciiCString(memory, toAddr);
                if (probed != null) {
                    addUnique(notes, "str=\"" + escapeSingleLine(probed) + "\"");
                }
            }
        }

        return String.join(", ", notes);
    }

    private void addUnique(List<String> list, String item) {
        if (!list.contains(item)) {
            list.add(item);
        }
    }

    private String probeAsciiCString(Memory memory, Address addr) {
        StringBuilder sb = new StringBuilder(MAX_STRING_PROBE);
        try {
            for (int i = 0; i < MAX_STRING_PROBE; i++) {
                byte raw = memory.getByte(addr.add(i));
                int u = raw & 0xff;
                if (u == 0) {
                    return sb.length() >= 2 ? sb.toString() : null;
                }
                if (u < 0x20 || u > 0x7e) {
                    return null;
                }
                sb.append((char) u);
            }
        } catch (Exception ex) {
            return null;
        }
        return null;
    }

    private String escapeSingleLine(String text) {
        StringBuilder sb = new StringBuilder(text.length());
        for (int i = 0; i < text.length(); i++) {
            char c = text.charAt(i);
            switch (c) {
                case '\\':
                    sb.append("\\\\");
                    break;
                case '"':
                    sb.append("\\\"");
                    break;
                case '\n':
                    sb.append("\\n");
                    break;
                case '\r':
                    sb.append("\\r");
                    break;
                case '\t':
                    sb.append("\\t");
                    break;
                default:
                    if (c >= 0x20 && c <= 0x7e) {
                        sb.append(c);
                    } else {
                        sb.append(String.format("\\x%02x", (int) c & 0xff));
                    }
                    break;
            }
        }
        return sb.toString();
    }
}
