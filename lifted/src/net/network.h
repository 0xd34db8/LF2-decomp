#pragma once

#include <cstddef>
#include <cstdint>
#include <string>
#include <string_view>
#include <array>
#include <vector>
#include "gameplay/entity.h"

namespace lf2 {

// LF2 standard network ports (0x00402B60 local bind port 5000, remote port 0x3039 / 12345)
constexpr uint16_t LF2_LOCAL_PORT = 5000;
constexpr uint16_t LF2_DEFAULT_PORT = 12345;

// WinSock WSAAsyncSelect event bitmasks (0x00402EC0)
constexpr uint16_t LF2_FD_READ    = 0x01;
constexpr uint16_t LF2_FD_ACCEPT  = 0x08;
constexpr uint16_t LF2_FD_CONNECT = 0x10;
constexpr uint16_t LF2_FD_CLOSE   = 0x20;

// Graceful disconnect banner sent on exit (0x00402D70)
constexpr std::string_view LF2_EXIT_MSG = "Client want to EXIT.";

// Handshake constants
constexpr std::string_view LF2_HANDSHAKE_MSG = "u can connect";
constexpr size_t LF2_HANDSHAKE_LEN = 14;          // "u can connect\0" (13 ASCII chars + null terminator)
constexpr size_t LF2_HANDSHAKE_77_LEN = 77;       // Slot negotiation & player names
constexpr size_t LF2_PRNG_SEED_LEN = 3001;        // 1-byte header + 3,000-byte PRNG table

// 22-byte Lockstep Packet Size
constexpr size_t LF2_PACKET_SIZE = 22; // 0x16

// Input bitmask definitions (0x004197A0 / 0x004198F0 / 0x00419A60)
// Base idle active bit 0 is set in network packets (0x01)
enum NetInputBits : uint8_t {
    NET_KEY_IDLE    = 0x01,
    NET_KEY_DEFEND  = 0x02,
    NET_KEY_JUMP    = 0x04,
    NET_KEY_ATTACK  = 0x08,
    NET_KEY_RIGHT   = 0x10,
    NET_KEY_LEFT    = 0x20,
    NET_KEY_DOWN    = 0x40,
    NET_KEY_UP      = 0x80,
};

// Function key bits packed in net_packet_t::func_keys_1 (+10)
enum NetFuncKey1Bits : uint8_t {
    NET_FKEY1_F1 = 0x02,
    NET_FKEY1_F4 = 0x04,
    NET_FKEY1_F5 = 0x08,
    NET_FKEY1_F6 = 0x10,
    NET_FKEY1_F7 = 0x20,
    NET_FKEY1_F2 = 0x40,
    NET_FKEY1_F9 = 0x80,
};

// Function key & cheat unlock bits packed in net_packet_t::func_keys_2 (+12)
enum NetFuncKey2Bits : uint8_t {
    NET_FKEY2_F3         = 0x02,
    NET_FKEY2_F8         = 0x04,
    NET_FKEY2_LF2NET     = 0x08,
    NET_FKEY2_HEROFIGHTER= 0x10,
};

// 1:1 Binary Layout of the 22-byte Network Packet (0x0044D040 / 0x0044F198)
// Verified via disassembly at 0x0041CB50 - 0x0041CCD0:
#pragma pack(push, 1)
struct net_packet_t {
    uint8_t  player_inputs[8]; // +0..+7: Packed inputs for player slots 0..7 (base 0x01)
    uint8_t  control_flags;    // +8: Base 0x01
    uint8_t  seq_counter;      // +9: Frame sequence counter modulo 50 (checked -> "Connection Lost!")
    uint8_t  func_keys_1;      // +10: Function key bitmask 1 (base 0x01)
    uint8_t  version_tag;      // +11: Protocol/version byte (checked -> "Version not matched!")
    uint8_t  func_keys_2;      // +12: Function key bitmask 2 (base 0x01)
    uint8_t  hp_checksum;      // +13: Active player cumulative HP checksum ((sum % 100) + 1 -> "Synchronisation Error!")
    uint8_t  data_crc_lo;      // +14: Data checksum low byte (DAT_0044f620 & 0xFF)
    uint8_t  data_crc_hi;      // +15: Data checksum high byte (arithmetic shift >> 8)
    uint8_t  payload[6];       // +16..+21: {1, 1, 1, 1, 0, 0}
};
#pragma pack(pop)

static_assert(sizeof(net_packet_t) == LF2_PACKET_SIZE, "net_packet_t must be exactly 22 bytes (0x16)");
static_assert(offsetof(net_packet_t, seq_counter) == 9, "seq_counter must be at offset 9");
static_assert(offsetof(net_packet_t, func_keys_1) == 10, "func_keys_1 must be at offset 10");
static_assert(offsetof(net_packet_t, version_tag) == 11, "version_tag must be at offset 11");
static_assert(offsetof(net_packet_t, func_keys_2) == 12, "func_keys_2 must be at offset 12");
static_assert(offsetof(net_packet_t, hp_checksum) == 13, "hp_checksum must be at offset 13");
static_assert(offsetof(net_packet_t, data_crc_lo) == 14, "data_crc_lo must be at offset 14");
static_assert(offsetof(net_packet_t, data_crc_hi) == 15, "data_crc_hi must be at offset 15");

// 77-byte Slot & Name Handshake Packet
#pragma pack(push, 1)
struct net_handshake_77_t {
    char slot_mask[8];       // +0..+7: "00001111" (Client slots 5-8) or "11110000" (Host slots 1-4)
    char padding_zeros[24];  // +8..+31: 24 bytes of zero padding ('0')
    char player_names[44];   // +32..+75: 4 * (10 bytes name + 1 byte '_')
    char null_terminator;    // +76: ending '\0'
};
#pragma pack(pop)

static_assert(sizeof(net_handshake_77_t) == LF2_HANDSHAKE_77_LEN, "net_handshake_77_t must be exactly 77 bytes");

// 3,001-byte PRNG Seed Packet
#pragma pack(push, 1)
struct net_prng_seed_packet_t {
    uint8_t tag;               // +0: 0x01
    uint8_t seed_table[3000];  // +1..+3000: 3,000-byte precomputed circular PRNG table
};
#pragma pack(pop)

static_assert(sizeof(net_prng_seed_packet_t) == LF2_PRNG_SEED_LEN, "net_prng_seed_packet_t must be exactly 3001 bytes");

// Network Synchronization Result Codes
enum class SyncResult {
    OK = 0,
    CONNECTION_LOST   = 1, // "Connection Lost!" (Offset +9 sequence mismatch)
    VERSION_MISMATCH  = 2, // "Version not matched!" (Offset +11 version mismatch)
    DESYNCHRONIZATION = 3, // "Synchronisation Error!" (Offset +13 HP checksum mismatch)
    DATA_MISMATCH     = 4  // "Data Error! You and your opponent have different set of data files." (Offsets +14..+15)
};

// Network Session Mode
enum class NetMode {
    OFFLINE,
    HOST,
    CLIENT
};

// 1:1 Binary Layout of the IP/Lobby text input widget (0x004031B0 / 0x004031D0)
#pragma pack(push, 4)
struct net_lobby_input_t {
    int32_t active;     // +0x000: 1 while accepting typing, cleared to 0 on Enter / ctor
    char    text[300];  // +0x004: NUL-terminated ASCII buffer (uninitialized by ctor)
    int32_t cursor;     // +0x130: current write/cursor index
    int32_t key_count;  // +0x134: accepted keystroke counter
};
#pragma pack(pop)

static_assert(sizeof(net_lobby_input_t) == 0x138, "net_lobby_input_t must be 312 bytes (0x138)");
static_assert(offsetof(net_lobby_input_t, text) == 0x004, "net_lobby_input_t::text must be at +0x004");
static_assert(offsetof(net_lobby_input_t, cursor) == 0x130, "net_lobby_input_t::cursor must be at +0x130");
static_assert(offsetof(net_lobby_input_t, key_count) == 0x134, "net_lobby_input_t::key_count must be at +0x134");

// 1:1 Lobby text input constructor and WM_KEYDOWN handler (0x004031B0, 0x004031D0)
void net_lobby_input_ctor(net_lobby_input_t* state);
void net_lobby_key_msg(net_lobby_input_t* state, uint32_t vk_code);

// Extracted state block representing globals mutated during handshake and teardown
struct net_session_state_t {
    int32_t net_role = 0;                               // DAT_0044f1af: 0=none, 1=client, 2=host
    uint8_t connected_flag = 0;                         // DAT_0044f1ae: set to 1 once handshake completes
    int32_t slot_map[8] = {1, 2, 3, 4, 0, 0, 0, 0};     // DAT_00450b4c[0..7] (-1 = claimed by remote)
    char    local_player_names[4][12] = {};             // Local slots packed into 4x11 bytes with '_' padding
    char    remote_player_names[4][12] = {};            // Remote slots unpacked from 4x11 bytes ('_' -> '\0')
    char    local_player_tag[8] = {};                   // DAT_0044f208: up to 4 chars appended on exit
};

class network_manager_t {
public:
    network_manager_t();
    ~network_manager_t();

    // IPv4 adapter filtering & local IP selection (0x00402A60, 0x00402AD0)
    static bool is_public_ipv4(const char* ip_str);
    static int select_local_ipv4(const std::vector<std::string>& candidates, std::string& out_selected_ip);
    static std::string detect_local_ip();
    static const std::string& get_local_ip();

    // Initialize / shutdown socket subsystem (WinSock / BSD, 0x00402B60)
    static bool initialize_subsystem();
    static void shutdown_subsystem();

    // Connection management
    bool start_host(uint16_t port = LF2_DEFAULT_PORT);
    bool accept_connection();
    bool connect_to_host(const std::string& host_ip, uint16_t port = LF2_DEFAULT_PORT);
    void disconnect();

    // Exit banner packet & graceful close (0x00402D70)
    static std::string build_exit_packet(const char* player_tag);
    bool close_and_exit(const net_session_state_t* session = nullptr);

    // Handshake communication & 77-byte slot/name codec
    bool send_handshake_14();
    bool receive_handshake_14();
    bool send_slots_77(const net_handshake_77_t& packet);
    bool receive_slots_77(net_handshake_77_t& out_packet);
    bool send_prng_seed_3001(const uint8_t* table_3000);
    bool receive_prng_seed_3001(uint8_t* out_table_3000);
    int receive_raw(char* buf, int max_len);

    static net_handshake_77_t build_host_handshake_77(const net_session_state_t& session);
    static void apply_client_handshake_77(net_session_state_t& session, const net_handshake_77_t& recv_pkt);

    // Async WinSock socket event dispatcher (0x00402EC0: FD_READ/ACCEPT/CONNECT/CLOSE)
    bool handle_socket_event(uint16_t event_mask,
                             net_session_state_t& session,
                             bool* out_remote_closed = nullptr,
                             net_handshake_77_t* out_host_pkt = nullptr);

    // 22-byte lockstep transmission & reception (non-blocking)
    bool send_packet(const net_packet_t& packet);
    bool receive_packet(net_packet_t& out_packet);
    // 1:1 Host (send->recv) vs Client (recv->send) lockstep exchange (0x0041C5F0)
    bool exchange_lockstep(const net_packet_t& local_pkt, net_packet_t& out_remote_pkt);

    // 1:1 Lifted Helper Routines
    static void init_packet(net_packet_t& pkt);
    static uint8_t pack_input(const input_state_t& input);
    static void unpack_input(uint8_t packed, input_state_t& out_input);
    static uint8_t compute_hp_checksum(const object_t* const* objects, int count);
    static void encode_data_crc(net_packet_t& pkt, int32_t data_crc);

    // 1:1 Lifted Desync Verifier (0x0041CC27 - 0x0041CCD0)
    static SyncResult verify_sync(const net_packet_t& local_pkt, const net_packet_t& remote_pkt);

    // Get human-readable error string matching authentic LF2 modal dialogs
    static const char* get_sync_error_string(SyncResult result);

    // State queries
    NetMode get_mode() const { return m_mode; }
    bool is_connected() const { return m_connected; }
    uint16_t get_port() const { return m_port; }

private:
    NetMode m_mode = NetMode::OFFLINE;
    bool m_connected = false;
    uint16_t m_port = LF2_DEFAULT_PORT;
    intptr_t m_socket = -1;
    intptr_t m_listen_socket = -1;

    void set_non_blocking(intptr_t sock);
};

} // namespace lf2
