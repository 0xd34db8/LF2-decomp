#include <iostream>
#include <cassert>
#include <cstring>
#include <thread>
#include <chrono>

#include "app/app.h"
#include "net/network.h"
#include "core/random.h"

using namespace lf2;

void test_packet_structure() {
    std::cout << "[+] Testing Network Packet Binary Layouts (0x0041CB50 - 0x0041CCD0)..." << std::endl;
    
    // 1. 22-byte gameplay lockstep packet
    static_assert(sizeof(net_packet_t) == 22, "net_packet_t size must be exactly 22 bytes!");
    static_assert(offsetof(net_packet_t, player_inputs) == 0);
    static_assert(offsetof(net_packet_t, control_flags) == 8);
    static_assert(offsetof(net_packet_t, seq_counter)   == 9);
    static_assert(offsetof(net_packet_t, version_tag)   == 11);
    static_assert(offsetof(net_packet_t, hp_checksum)   == 13);
    assert(sizeof(net_packet_t) == 22);

    // 2. 77-byte slot handshake packet
    static_assert(sizeof(net_handshake_77_t) == 77, "net_handshake_77_t size must be exactly 77 bytes!");
    static_assert(offsetof(net_handshake_77_t, slot_mask) == 0);
    static_assert(offsetof(net_handshake_77_t, padding_zeros) == 8);
    static_assert(offsetof(net_handshake_77_t, player_names) == 32);
    static_assert(offsetof(net_handshake_77_t, null_terminator) == 76);
    assert(sizeof(net_handshake_77_t) == 77);

    // 3. 3,001-byte PRNG seed exchange packet
    static_assert(sizeof(net_prng_seed_packet_t) == 3001, "net_prng_seed_packet_t size must be 3001 bytes!");
    static_assert(offsetof(net_prng_seed_packet_t, tag) == 0);
    static_assert(offsetof(net_prng_seed_packet_t, seed_table) == 1);
    assert(sizeof(net_prng_seed_packet_t) == 3001);

    std::cout << "    22-byte lockstep, 77-byte slot, and 3001-byte PRNG packet layouts verified 100%!" << std::endl;
}

void test_input_packing() {
    std::cout << "[+] Testing 1:1 Controller Input Bit Packing (0x0041C9C0 - 0x0041CAAC)..." << std::endl;

    input_state_t in{};
    in.up = true;
    in.right = true;
    in.attack = true;
    in.jump = false;
    in.defend = false;
    in.down = false;
    in.left = false;

    uint8_t packed = network_manager_t::pack_input(in);
    // Base Idle (0x01) | Attack (0x08) | Right (0x10) | Up (0x80) = 0x99
    assert(NET_KEY_IDLE == 0x01 && NET_KEY_DEFEND == 0x02 && NET_KEY_JUMP == 0x04 &&
           NET_KEY_ATTACK == 0x08 && NET_KEY_RIGHT == 0x10 && NET_KEY_LEFT == 0x20 &&
           NET_KEY_DOWN == 0x40 && NET_KEY_UP == 0x80);
    assert(packed == (NET_KEY_IDLE | NET_KEY_UP | NET_KEY_RIGHT | NET_KEY_ATTACK));
    assert((packed & NET_KEY_IDLE) != 0);
    assert((packed & NET_KEY_UP) != 0);
    assert((packed & NET_KEY_RIGHT) != 0);
    assert((packed & NET_KEY_ATTACK) != 0);

    input_state_t unpacked{};
    network_manager_t::unpack_input(packed, unpacked);
    assert(unpacked.up == true);
    assert(unpacked.right == true);
    assert(unpacked.attack == true);
    assert(unpacked.jump == false);
    assert(unpacked.defend == false);
    assert(unpacked.down == false);
    assert(unpacked.left == false);

    // Test all flags active: 1 + 2 + 4 + 8 + 16 + 32 + 64 + 128 = 255 (0xFF)
    input_state_t all_keys{};
    all_keys.up = true;
    all_keys.down = true;
    all_keys.left = true;
    all_keys.right = true;
    all_keys.attack = true;
    all_keys.jump = true;
    all_keys.defend = true;

    uint8_t all_packed = network_manager_t::pack_input(all_keys);
    assert(all_packed == 255); // 0xFF exactly as documented in LFE forum

    input_state_t all_unpacked{};
    network_manager_t::unpack_input(all_packed, all_unpacked);
    assert(all_unpacked.up == true);
    assert(all_unpacked.down == true);
    assert(all_unpacked.left == true);
    assert(all_unpacked.right == true);
    assert(all_unpacked.attack == true);
    assert(all_unpacked.jump == true);
    assert(all_unpacked.defend == true);

    std::cout << "    Input bit packing & unpacking round-trip verified 100% (All keys = 255)!" << std::endl;
}

void test_checksum_and_sync() {
    std::cout << "[+] Testing HP Checksumming & Desynchronization Verifier (0x0041CC27 - 0x0041CCD0)..." << std::endl;

    // Mock 4 objects
    object_t obj0{}, obj1{}, obj2{}, obj3{};
    obj0.hp = 500;
    obj1.hp = 350;
    obj2.hp = 480;
    obj3.hp = 200;

    const object_t* objects[4] = { &obj0, &obj1, &obj2, &obj3 };
    int32_t hp_sum = 500 + 350 + 480 + 200;
    uint8_t checksum = network_manager_t::compute_hp_checksum(objects, 4);
    assert(checksum == static_cast<uint8_t>((hp_sum - (hp_sum / 100) * 100) + 1));

    // Construct local packet matching authentic binary fields
    net_packet_t local_pkt{};
    network_manager_t::init_packet(local_pkt);
    assert(local_pkt.control_flags == 0x01 && local_pkt.func_keys_1 == 0x01 && local_pkt.func_keys_2 == 0x01);
    local_pkt.seq_counter = 12; // Modulo 50 counter
    local_pkt.version_tag = 0x1E; // Version tag
    local_pkt.hp_checksum = checksum;
    network_manager_t::encode_data_crc(local_pkt, 0x1234);

    // Test OK condition
    net_packet_t remote_pkt = local_pkt;
    assert(network_manager_t::verify_sync(local_pkt, remote_pkt) == SyncResult::OK);

    // Test Sequence mismatch at Offset +9 -> Connection Lost! (0x0041CC27)
    remote_pkt.seq_counter = 11;
    assert(network_manager_t::verify_sync(local_pkt, remote_pkt) == SyncResult::CONNECTION_LOST);
    assert(std::strcmp(network_manager_t::get_sync_error_string(SyncResult::CONNECTION_LOST), "Connection Lost!") == 0);

    // Test Version mismatch at Offset +11 -> Version not matched! (0x0041CC78)
    remote_pkt = local_pkt;
    remote_pkt.version_tag = 0x02;
    assert(network_manager_t::verify_sync(local_pkt, remote_pkt) == SyncResult::VERSION_MISMATCH);
    assert(std::strcmp(network_manager_t::get_sync_error_string(SyncResult::VERSION_MISMATCH), "Version not matched!") == 0);

    // Test HP divergence at Offset +13 -> Synchronisation Error! (0x0041CCB5)
    remote_pkt = local_pkt;
    remote_pkt.hp_checksum = static_cast<uint8_t>(checksum - 5);
    assert(network_manager_t::verify_sync(local_pkt, remote_pkt) == SyncResult::DESYNCHRONIZATION);
    assert(std::strcmp(network_manager_t::get_sync_error_string(SyncResult::DESYNCHRONIZATION), "Synchronisation Error!") == 0);

    // Test Data CRC divergence at Offsets +14..+15 -> Data Error!
    remote_pkt = local_pkt;
    remote_pkt.data_crc_lo ^= 0x01;
    assert(network_manager_t::verify_sync(local_pkt, remote_pkt) == SyncResult::DATA_MISMATCH);
    assert(std::strcmp(network_manager_t::get_sync_error_string(SyncResult::DATA_MISMATCH),
                       "Data Error! You and your opponent have different set of data files.") == 0);

    std::cout << "    Desync verifier matched all 4 authentic LF2 error dialog states!" << std::endl;
}

void test_live_loopback_lockstep() {
    std::cout << "[+] Testing Live Handshake & 22-Byte Lockstep Transmission..." << std::endl;

    constexpr uint16_t test_port = 12349;
    network_manager_t host;
    network_manager_t client;

    bool host_ok = host.start_host(test_port);
    assert(host_ok);
    assert(host.get_mode() == NetMode::HOST);

    // Connect client to 127.0.0.1
    bool client_ok = client.connect_to_host("127.0.0.1", test_port);
    assert(client_ok);
    assert(client.get_mode() == NetMode::CLIENT);

    // Host accepts incoming client connection
    bool accepted = host.accept_connection();
    assert(accepted);
    assert(host.is_connected());

    // 1. Handshake Phase 1: Host sends 14-byte "u can connect\0"
    assert(host.send_handshake_14());
    std::this_thread::sleep_for(std::chrono::milliseconds(20));
    assert(client.receive_handshake_14());

    // 2. Handshake Phase 2: Slot & Name Negotiation (77 bytes)
    net_handshake_77_t client_slots{};
    std::memcpy(client_slots.slot_mask, "00001111", 8);
    std::memset(client_slots.padding_zeros, '0', 24);
    std::snprintf(client_slots.player_names, 44, "Player---1_Player---2_Player---3_Player---4_");
    client_slots.null_terminator = '\0';

    assert(client.send_slots_77(client_slots));
    std::this_thread::sleep_for(std::chrono::milliseconds(20));
    net_handshake_77_t host_recv_slots{};
    assert(host.receive_slots_77(host_recv_slots));
    assert(std::memcmp(host_recv_slots.slot_mask, "00001111", 8) == 0);

    // 3. Handshake Phase 3: 3,001-byte PRNG Seed Table
    uint8_t prng_mock[3000];
    for (int i = 0; i < 3000; ++i) prng_mock[i] = static_cast<uint8_t>(i & 0xFF);
    assert(host.send_prng_seed_3001(prng_mock));
    std::this_thread::sleep_for(std::chrono::milliseconds(30));
    uint8_t client_recv_prng[3000];
    assert(client.receive_prng_seed_3001(client_recv_prng));
    assert(std::memcmp(prng_mock, client_recv_prng, 3000) == 0);

    // 4. Gameplay Loop: 22-byte lockstep frame packets
    net_packet_t send_pkt{};
    send_pkt.player_inputs[0] = NET_KEY_IDLE | NET_KEY_ATTACK | NET_KEY_RIGHT;
    send_pkt.player_inputs[1] = NET_KEY_IDLE | NET_KEY_DEFEND;
    send_pkt.control_flags = 0;
    send_pkt.seq_counter = 1;
    send_pkt.version_tag = 0x01;
    send_pkt.hp_checksum = 120;

    assert(client.send_packet(send_pkt));
    std::this_thread::sleep_for(std::chrono::milliseconds(20));
    net_packet_t recv_pkt{};
    assert(host.receive_packet(recv_pkt));

    assert(recv_pkt.player_inputs[0] == send_pkt.player_inputs[0]);
    assert(recv_pkt.player_inputs[1] == send_pkt.player_inputs[1]);
    assert(recv_pkt.seq_counter == send_pkt.seq_counter);
    assert(recv_pkt.version_tag == send_pkt.version_tag);
    assert(recv_pkt.hp_checksum == send_pkt.hp_checksum);

    // 5. Bidirectional Host (send->recv) & Client (recv->send) exchange_lockstep with F-key bits
    net_packet_t host_out{}, client_out{}, host_in{}, client_in{};
    network_manager_t::init_packet(host_out);
    network_manager_t::init_packet(client_out);
    host_out.seq_counter = 5;
    host_out.version_tag = 0x1E;
    host_out.hp_checksum = 31;
    host_out.func_keys_1 |= NET_FKEY1_F6;
    client_out.seq_counter = 5;
    client_out.version_tag = 0x1E;
    client_out.hp_checksum = 31;
    client_out.func_keys_2 |= NET_FKEY2_F8;

    bool exch_client_ok = false;
    std::thread client_thr([&]() {
        exch_client_ok = client.exchange_lockstep(client_out, client_in);
    });
    assert(host.exchange_lockstep(host_out, host_in));
    client_thr.join();
    assert(exch_client_ok);
    assert((host_in.func_keys_2 & NET_FKEY2_F8) != 0);
    assert((client_in.func_keys_1 & NET_FKEY1_F6) != 0);
    assert(network_manager_t::verify_sync(host_out, host_in) == SyncResult::OK);
    assert(network_manager_t::verify_sync(client_out, client_in) == SyncResult::OK);

    host.disconnect();
    client.disconnect();

    std::cout << "    Full 14-byte, 77-byte, 3001-byte handshake and bidirectional 22-byte lockstep verified 100%!" << std::endl;
}

void test_ipv4_filter_and_adapter_selection() {
    std::cout << "[+] Testing IPv4 Privacy Filter & Adapter Selection (0x00402A60, 0x00402AD0, 0x00402B60)..." << std::endl;

    // Null & public / non-filtered ranges
    assert(network_manager_t::is_public_ipv4(nullptr) == true);
    assert(network_manager_t::is_public_ipv4("") == true);
    assert(network_manager_t::is_public_ipv4("203.0.113.5") == true);
    assert(network_manager_t::is_public_ipv4("172.16.0.1") == true);   // LF2 does not filter 172.16.x.x
    assert(network_manager_t::is_public_ipv4("100.64.0.1") == true);   // Only "10." is filtered
    assert(network_manager_t::is_public_ipv4("192.169.1.1") == true);

    // Filtered private/loopback/link-local prefixes
    assert(network_manager_t::is_public_ipv4("10.0.0.1") == false);
    assert(network_manager_t::is_public_ipv4("192.168.1.50") == false);
    assert(network_manager_t::is_public_ipv4("169.254.12.34") == false);
    assert(network_manager_t::is_public_ipv4("127.0.0.1") == false);
    assert(network_manager_t::is_public_ipv4("127.1.2.3") == false);

    // Adapter selection (0x00402AD0)
    std::string selected;
    assert(network_manager_t::select_local_ipv4({}, selected) == 0);
    assert(selected.empty());

    std::vector<std::string> mixed = {"192.168.1.2", "10.0.0.5", "198.51.100.9", "203.0.113.1"};
    assert(network_manager_t::select_local_ipv4(mixed, selected) == 2);
    assert(selected == "198.51.100.9");

    // 5-adapter cap: 6th public entry must not be inspected, falls back to index 0
    std::vector<std::string> capped = {
        "127.0.0.1", "192.168.0.1", "10.0.0.1", "169.254.1.1", "127.0.1.1", "8.8.8.8"
    };
    assert(network_manager_t::select_local_ipv4(capped, selected) == 0);
    assert(selected == "127.0.0.1");

    // WinSock/adapter init (0x00402B60)
    assert(network_manager_t::initialize_subsystem());
    network_manager_t::shutdown_subsystem();

    std::cout << "    IPv4 filter, 5-adapter scan cap, and WinSock init verified 100%!" << std::endl;
}

void test_lobby_input_state_machine() {
    std::cout << "[+] Testing Net Lobby Keystroke Input (0x004031B0, 0x004031D0)..." << std::endl;

    static_assert(sizeof(net_lobby_input_t) == 0x138, "net_lobby_input_t must be 312 bytes");
    static_assert(offsetof(net_lobby_input_t, text) == 0x004, "text offset mismatch");
    static_assert(offsetof(net_lobby_input_t, cursor) == 0x130, "cursor offset mismatch");
    static_assert(offsetof(net_lobby_input_t, key_count) == 0x134, "key_count offset mismatch");

    net_lobby_input_t input{};
    std::memcpy(input.text, "192.168.0.1", 12);
    input.active = 1;
    input.cursor = 11;
    input.key_count = 11;

    // 0x004031B0 resets control fields while preserving pre-existing text buffer
    net_lobby_input_ctor(&input);
    assert(input.active == 0);
    assert(input.cursor == 0);
    assert(input.key_count == 0);
    assert(std::memcmp(input.text, "192.168.0.1", 12) == 0);

    // 0x004031D0 handles '0'..'9', ' ', '.', and exact 'B'..'Y' range (excluding 'A' and 'Z')
    input.active = 1;
    const uint32_t keys[] = { '1', '2', '7', 0xBE, '0', 0x20, 'B', 'Y', 'A', 'Z', '/' };
    for (uint32_t vk : keys) {
        net_lobby_key_msg(&input, vk);
    }
    assert(std::strcmp(input.text, "127.0 BY") == 0);
    assert(input.cursor == 8);
    assert(input.key_count == 8);

    // Backspace deletes last char without decrementing key_count, clamps at 0
    net_lobby_key_msg(&input, 0x08);
    net_lobby_key_msg(&input, 0x08);
    assert(std::strcmp(input.text, "127.0 ") == 0);
    assert(input.cursor == 6);
    assert(input.key_count == 8);

    for (int i = 0; i < 10; ++i) {
        net_lobby_key_msg(&input, 0x08);
    }
    assert(input.cursor == 0);
    assert(input.text[0] == '\0');

    // Enter deactivates input widget
    net_lobby_key_msg(&input, 0x0D);
    assert(input.active == 0);

    std::cout << "    Net lobby ctor and WM_KEYDOWN quirk ('B'..'Y' excl A/Z, '.', BS, Enter) verified 100%!" << std::endl;
}

void test_handshake_codec_async_accept_and_exit() {
    std::cout << "[+] Testing 77-Byte Codec, FD_ACCEPT/FD_CLOSE, and Exit Banner (0x00402EC0, 0x00402D70)..." << std::endl;

    // 1. Pure 77-byte codec parity checks
    net_session_state_t host_cfg{};
    std::snprintf(host_cfg.local_player_names[0], 12, "Dennis");
    std::snprintf(host_cfg.local_player_names[1], 12, "Davis");
    host_cfg.local_player_names[2][0] = '\0';
    std::snprintf(host_cfg.local_player_names[3], 12, "Louis");

    net_handshake_77_t built = network_manager_t::build_host_handshake_77(host_cfg);
    assert(std::memcmp(built.slot_mask, "11110000", 8) == 0);
    for (int i = 0; i < 24; ++i) {
        assert(built.padding_zeros[i] == '0');
    }
    assert(std::memcmp(built.player_names, "Dennis_____Davis_________________Louis______", 44) == 0);
    assert(built.null_terminator == '\0');

    net_handshake_77_t client_sample{};
    std::memcpy(client_sample.slot_mask, "10001100", 8);
    std::memset(client_sample.padding_zeros, '0', 24);
    std::memcpy(client_sample.player_names, "Woody______John_____________________________", 44);
    client_sample.null_terminator = '\0';

    net_session_state_t applied{};
    network_manager_t::apply_client_handshake_77(applied, client_sample);
    assert(applied.connected_flag == 1);
    assert(applied.slot_map[0] == -1);
    assert(applied.slot_map[1] == 2);
    assert(applied.slot_map[2] == 3);
    assert(applied.slot_map[3] == 4);
    assert(applied.slot_map[4] == -1);
    assert(applied.slot_map[5] == -1);
    assert(applied.slot_map[6] == 0);
    assert(std::strcmp(applied.remote_player_names[0], "Woody") == 0);
    assert(std::strcmp(applied.remote_player_names[1], "John") == 0);
    assert(applied.remote_player_names[2][0] == '\0');

    // 2. Exit banner formatting
    assert(network_manager_t::build_exit_packet(nullptr) == "Client want to EXIT.");
    assert(network_manager_t::build_exit_packet("") == "Client want to EXIT.");
    assert(network_manager_t::build_exit_packet("Host123") == "Client want to EXIT.Host");

    // 3. Non-accept event dispatch checks
    network_manager_t dummy;
    net_session_state_t dummy_session{};
    bool remote_closed = false;
    assert(dummy.handle_socket_event(LF2_FD_READ, dummy_session, &remote_closed) == true);
    assert(!remote_closed);
    assert(dummy.handle_socket_event(LF2_FD_CONNECT, dummy_session, &remote_closed) == true);
    assert(!remote_closed);
    assert(dummy.handle_socket_event(0x99, dummy_session, &remote_closed) == false);
    assert(dummy.handle_socket_event(LF2_FD_CLOSE, dummy_session, &remote_closed) == true);
    assert(remote_closed);

    // 4. Live loopback FD_ACCEPT full handshake + close_and_exit banner
    network_manager_t host;
    network_manager_t client;

    uint16_t port = 12355;
    bool listening = false;
    for (int attempt = 0; attempt < 10; ++attempt) {
        if (host.start_host(static_cast<uint16_t>(port + attempt))) {
            port = static_cast<uint16_t>(port + attempt);
            listening = true;
            break;
        }
    }
    assert(listening);

    net_session_state_t live_host_session{};
    std::snprintf(live_host_session.local_player_names[0], 12, "Julian");
    std::snprintf(live_host_session.local_player_names[1], 12, "Firzen");

    bool client_handshake_ok = false;
    bool client_closed_ok = false;
    net_handshake_77_t host_pkt_seen_by_client{};
    uint8_t prng_seen_by_client[3000] = {};

    std::thread client_thr([&]() {
        if (!client.connect_to_host("127.0.0.1", port)) {
            return;
        }

        bool got_14 = false;
        for (int i = 0; i < 40; ++i) {
            if (client.receive_handshake_14()) {
                got_14 = true;
                break;
            }
            std::this_thread::sleep_for(std::chrono::milliseconds(5));
        }
        if (!got_14) return;

        net_handshake_77_t c_slots{};
        std::memcpy(c_slots.slot_mask, "00001100", 8);
        std::memset(c_slots.padding_zeros, '0', 24);
        std::memcpy(c_slots.player_names, "ClientP5___ClientP6_________________________", 44);
        c_slots.null_terminator = '\0';
        if (!client.send_slots_77(c_slots)) return;

        bool got_77 = false;
        for (int i = 0; i < 40; ++i) {
            if (client.receive_slots_77(host_pkt_seen_by_client)) {
                got_77 = true;
                break;
            }
            std::this_thread::sleep_for(std::chrono::milliseconds(5));
        }
        if (!got_77) return;

        bool got_prng = false;
        for (int i = 0; i < 40; ++i) {
            if (client.receive_prng_seed_3001(prng_seen_by_client)) {
                got_prng = true;
                break;
            }
            std::this_thread::sleep_for(std::chrono::milliseconds(5));
        }
        if (!got_prng) return;

        client_handshake_ok = true;

        net_session_state_t client_exit_state{};
        std::snprintf(client_exit_state.local_player_tag, 8, "ABCD");
        client_closed_ok = client.close_and_exit(&client_exit_state);
    });

    // Wait briefly until kernel queues the connecting client, then invoke FD_ACCEPT
    bool accept_ok = false;
    for (int i = 0; i < 40; ++i) {
        if (host.handle_socket_event(LF2_FD_ACCEPT, live_host_session)) {
            accept_ok = true;
            break;
        }
        std::this_thread::sleep_for(std::chrono::milliseconds(5));
    }
    client_thr.join();

    assert(accept_ok);
    assert(client_handshake_ok);
    assert(client_closed_ok);
    assert(!client.is_connected());
    assert(live_host_session.net_role == 2);
    assert(live_host_session.connected_flag == 1);
    assert(live_host_session.slot_map[4] == -1);
    assert(live_host_session.slot_map[5] == -1);
    assert(std::strcmp(live_host_session.remote_player_names[0], "ClientP5") == 0);
    assert(std::strcmp(live_host_session.remote_player_names[1], "ClientP6") == 0);
    assert(std::memcmp(host_pkt_seen_by_client.slot_mask, "11110000", 8) == 0);
    assert(std::memcmp(prng_seen_by_client, lf2_random_active_table(), 3000) == 0);

    // Host should receive the 24-byte "Client want to EXIT.ABCD" banner sent by close_and_exit
    char exit_buf[64] = {};
    int total_exit = 0;
    for (int i = 0; i < 40 && total_exit < 24; ++i) {
        int r = host.receive_raw(exit_buf + total_exit, static_cast<int>(sizeof(exit_buf)) - 1 - total_exit);
        if (r > 0) {
            total_exit += r;
            if (total_exit >= 24) break;
        }
        std::this_thread::sleep_for(std::chrono::milliseconds(5));
    }
    assert(total_exit == 24);
    assert(std::strcmp(exit_buf, "Client want to EXIT.ABCD") == 0);

    // Calling close_and_exit on already offline client returns false cleanly
    assert(client.close_and_exit(nullptr) == false);
    host.disconnect();

    std::cout << "    Live FD_ACCEPT handshake, PRNG sync, and close_and_exit banner verified 100%!" << std::endl;
}

void test_app_net_lobby_handshake_and_exit() {
    std::cout << "[+] Testing app_t Net Lobby (IP typing, loopback handshake, PRNG sync & EXIT)..." << std::endl;
    SDL_SetHint(SDL_HINT_VIDEODRIVER, "dummy");

    app_t host_app;
    app_t client_app;
    assert(host_app.init(WINDOW_WIDTH, WINDOW_HEIGHT, false, true));
    assert(client_app.init(WINDOW_WIDTH, WINDOW_HEIGHT, false, true));

    // Title -> Network Game (row 1) -> NET_LOBBY
    host_app.change_scene(scene_t::TITLE);
    host_app.reset_input();
    host_app.set_mouse_state(320, 216 + 32 + 10, true);
    host_app.update();
    assert(host_app.get_scene() == scene_t::NET_LOBBY);
    assert(!host_app.get_net_local_ip().empty());
    host_app.render();

    // Test IP typing via on_key_down -> net_lobby_key_msg
    client_app.enter_net_lobby();
    client_app.reset_input();
    client_app.send_vk_down(VK_LF2_DOWN); client_app.update();
    client_app.send_vk_up(VK_LF2_DOWN);   client_app.update();
    client_app.send_vk_down(VK_LF2_RETURN); client_app.update();
    assert(client_app.get_net_lobby_state() == net_lobby_state_t::CLIENT_IP_INPUT);
    client_app.send_vk_down('1');
    client_app.send_vk_down('2');
    client_app.send_vk_down('7');
    assert(std::string(client_app.get_net_lobby_input().text) == "127");
    client_app.render();

    // Live loopback handshake on ephemeral port
    uint16_t port = 12365;
    bool hosting = false;
    for (int i = 0; i < 10; ++i) {
        if (host_app.net_lobby_start_host(static_cast<uint16_t>(port + i))) {
            port = static_cast<uint16_t>(port + i);
            hosting = true;
            break;
        }
    }
    assert(hosting);
    host_app.render();

    bool client_ok = false;
    std::thread client_thread([&]() {
        client_ok = client_app.net_lobby_connect_client("127.0.0.1", port);
    });

    bool host_ok = false;
    for (int tries = 0; tries < 200 && !host_ok; ++tries) {
        host_ok = host_app.net_lobby_poll_host_accept();
        if (!host_ok) SDL_Delay(5);
    }
    client_thread.join();

    assert(host_ok && client_ok);
    assert(host_app.get_scene() == scene_t::MODE_SELECT);
    assert(client_app.get_scene() == scene_t::MODE_SELECT);
    assert(host_app.get_net_session().connected_flag == 1);
    assert(client_app.get_net_session().connected_flag == 1);

    // Graceful disconnect sends "Client want to EXIT." and returns to TITLE
    client_app.net_lobby_cancel_and_exit();
    assert(client_app.get_scene() == scene_t::TITLE);
    char exit_buf[64]{};
    SDL_Delay(20);
    int r = host_app.get_owned_network_manager().receive_raw(exit_buf, sizeof(exit_buf) - 1);
    assert(r >= 20 && std::strncmp(exit_buf, "Client want to EXIT.", 20) == 0);
    host_app.net_lobby_cancel_and_exit();
    assert(host_app.get_scene() == scene_t::TITLE);

    client_app.shutdown();
    host_app.shutdown();
    std::cout << "    app_t Net Lobby handshake, IP typing & EXIT banner verified!" << std::endl;
}

void test_app_loopback_multi_frame_battle_and_disconnect() {
    std::cout << "[+] Testing app_t Loopback Multi-Frame Battle Exchange & Graceful Disconnect..." << std::endl;
    SDL_SetHint(SDL_HINT_VIDEODRIVER, "dummy");

    app_t host_app;
    app_t client_app;
    assert(host_app.init(WINDOW_WIDTH, WINDOW_HEIGHT, false, true));
    assert(client_app.init(WINDOW_WIDTH, WINDOW_HEIGHT, false, true));

    // Handshake over loopback
    uint16_t port = 12385;
    bool hosting = false;
    for (int i = 0; i < 10; ++i) {
        if (host_app.net_lobby_start_host(static_cast<uint16_t>(port + i))) {
            port = static_cast<uint16_t>(port + i);
            hosting = true;
            break;
        }
    }
    assert(hosting);

    bool client_ok = false;
    std::thread ct([&]() {
        client_ok = client_app.net_lobby_connect_client("127.0.0.1", port);
    });
    bool host_ok = false;
    for (int tries = 0; tries < 200 && !host_ok; ++tries) {
        host_ok = host_app.net_lobby_poll_host_accept();
        if (!host_ok) SDL_Delay(5);
    }
    ct.join();
    assert(host_ok && client_ok);

    // Prepare identical synthetic fighters on both sides for deterministic lockstep
    file_t dummy{};
    dummy.id = 11;
    dummy.type = TYPE_CHARACTER;
    dummy.frames[0].present = 1;
    dummy.frames[0].state = 0;
    dummy.frames[0].wait = 5;
    dummy.frames[0].next = 0;

    auto setup_world = [&](app_t& app, int32_t local_slot) {
        app.set_selected_mode(MODE_VS);
        app.set_slot_config(0, true, local_slot == 0, 1, 1);
        app.set_slot_config(1, true, local_slot == 1, 1, 2);
        global_t& w = app.get_world();
        object_t* objs = app.get_fighters();
        std::memset(w.is_object_exists, 0, sizeof(w.is_object_exists));
        for (int i = 0; i < 2; ++i) {
            object_init(&objs[i]);
            objs[i].file = &dummy;
            objs[i].hp = 500;
            objs[i].dark_hp = 500;
            objs[i].max_hp = 500;
            objs[i].mp = 500;
            objs[i].team = static_cast<uint32_t>(i + 1);
            objs[i].owner = static_cast<uint32_t>(i);
            objs[i].x = (i == 0) ? 200 : 500;
            objs[i].x_position = static_cast<double>(objs[i].x);
            w.objects[i] = &objs[i];
            w.is_object_exists[i] = 1;
        }
        app.change_scene(scene_t::BATTLE);
    };

    setup_world(host_app, 0);
    setup_world(client_app, 1);

    // Run 10 synchronized lockstep frames (5 phase-0 network exchanges) on loopback threads
    std::thread client_sim([&]() {
        for (int f = 0; f < 10; ++f) {
            client_app.step_battle_frame();
            assert(client_app.get_last_net_sync() == SyncResult::OK);
        }
    });
    for (int f = 0; f < 10; ++f) {
        host_app.step_battle_frame();
        assert(host_app.get_last_net_sync() == SyncResult::OK);
    }
    client_sim.join();

    // Verify ESC on client returns to MODE_SELECT and sends "Client want to EXIT."
    client_app.send_vk_down(VK_LF2_ESCAPE);
    client_app.update();
    assert(client_app.get_scene() == scene_t::MODE_SELECT);
    char exit_buf[64]{};
    SDL_Delay(20);
    int r = host_app.get_owned_network_manager().receive_raw(exit_buf, sizeof(exit_buf) - 1);
    assert(r >= 20 && std::strncmp(exit_buf, "Client want to EXIT.", 20) == 0);

    host_app.send_vk_down(VK_LF2_ESCAPE);
    host_app.update();
    assert(host_app.get_scene() == scene_t::MODE_SELECT);

    client_app.shutdown();
    host_app.shutdown();
    std::cout << "    10-frame loopback lockstep battle & ESC graceful disconnect verified!" << std::endl;
}

int main(int argc, char* argv[]) {
    (void)argc;
    (void)argv;
    std::cout << "=== Little Fighter 2 Lockstep Network & Synchronization Tests ===" << std::endl;

    test_packet_structure();
    test_input_packing();
    test_checksum_and_sync();
    test_live_loopback_lockstep();
    test_ipv4_filter_and_adapter_selection();
    test_lobby_input_state_machine();
    test_handshake_codec_async_accept_and_exit();
    test_app_net_lobby_handshake_and_exit();
    test_app_loopback_multi_frame_battle_and_disconnect();

    std::cout << "[SUCCESS] All Network Sync & Lockstep Protocol tests passed with 100% precision!" << std::endl;
    return 0;
}
