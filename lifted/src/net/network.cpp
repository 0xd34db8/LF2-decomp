#include "network.h"
#include "core/random.h"
#include <cstdio>
#include <cstring>
#include <iostream>

#if defined(_WIN32)
#include <winsock2.h>
#include <ws2tcpip.h>
typedef int socklen_t;
#define CLOSE_SOCKET(s) closesocket(s)
#else
#include <sys/types.h>
#include <sys/socket.h>
#include <sys/select.h>
#include <netinet/in.h>
#include <arpa/inet.h>
#include <unistd.h>
#include <fcntl.h>
#include <netdb.h>
#define INVALID_SOCKET (-1)
#define SOCKET_ERROR (-1)
#define CLOSE_SOCKET(s) ::close(s)
#endif

namespace lf2 {

static std::string g_detected_local_ip;

// VERIFIED: LF2 0x004031b0
void net_lobby_input_ctor(net_lobby_input_t* state) {
    if (!state) return;
    // Preserve existing state->text contents per 0x004031B0; reset control fields only.
    state->active = 0;
    state->cursor = 0;
    state->key_count = 0;
}

// VERIFIED: LF2 0x004031d0
void net_lobby_key_msg(net_lobby_input_t* state, uint32_t vk_code) {
    if (!state) return;

    char ch = 0;
    bool accepted = false;
    if (vk_code == 0x20) {
        ch = ' ';
        accepted = true;
    } else if (vk_code == 0xBE) {
        ch = '.';
        accepted = true;
    } else if ((vk_code - 0x42U) <= 0x17U) {
        // Exact 0x004031D0 character range ('B'..'Y'), intentionally excluding 'A' (0x41) and 'Z' (0x5A).
        ch = static_cast<char>(vk_code);
        accepted = true;
    } else if ((vk_code - 0x30U) <= 9U) {
        ch = static_cast<char>(vk_code);
        accepted = true;
    }

    if (accepted) {
        if (state->cursor >= 0 && state->cursor < static_cast<int32_t>(sizeof(state->text) - 1)) {
            state->text[state->cursor] = ch;
            state->key_count += 1;
            state->cursor += 1;
            state->text[state->cursor] = '\0';
        }
        return;
    }

    if (vk_code == 0x08) {
        if (state->cursor > 0) {
            state->cursor -= 1;
            state->text[state->cursor] = '\0';
        }
    } else if (vk_code == 0x0D) {
        state->active = 0;
    }
}

network_manager_t::network_manager_t() = default;

network_manager_t::~network_manager_t() {
    disconnect();
}

// VERIFIED: LF2 0x00402a60
bool network_manager_t::is_public_ipv4(const char* ip_str) {
    if (!ip_str) {
        return true;
    }
    if (ip_str[0] == '1') {
        if (std::strncmp(ip_str, "10.", 3) == 0) {
            return false;
        }
        if (std::strncmp(ip_str, "192.168", 7) == 0) {
            return false;
        }
        if (std::strncmp(ip_str, "169.254", 7) == 0) {
            return false;
        }
        if (std::strncmp(ip_str, "127", 3) == 0) {
            return false;
        }
    }
    return true;
}

// VERIFIED: LF2 0x00402ad0
int network_manager_t::select_local_ipv4(const std::vector<std::string>& candidates, std::string& out_selected_ip) {
    if (candidates.empty()) {
        out_selected_ip.clear();
        return 0;
    }

    int best_idx = 0;
    out_selected_ip = candidates[0];

    const int limit = (candidates.size() < 5) ? static_cast<int>(candidates.size()) : 5;
    for (int i = 0; i < limit; ++i) {
        if (is_public_ipv4(candidates[i].c_str())) {
            best_idx = i;
            out_selected_ip = candidates[i];
            break;
        }
    }
    return best_idx;
}

std::string network_manager_t::detect_local_ip() {
    char hostname[256] = {};
    if (gethostname(hostname, sizeof(hostname)) != 0) {
        return g_detected_local_ip;
    }

    struct hostent* he = gethostbyname(hostname);
    if (!he || !he->h_addr_list) {
        return g_detected_local_ip;
    }

    std::vector<std::string> candidates;
    for (int i = 0; i < 5 && he->h_addr_list[i] != nullptr; ++i) {
        char ip_buf[INET_ADDRSTRLEN] = {};
        if (inet_ntop(AF_INET, he->h_addr_list[i], ip_buf, sizeof(ip_buf)) != nullptr) {
            candidates.emplace_back(ip_buf);
        }
    }
    select_local_ipv4(candidates, g_detected_local_ip);
    return g_detected_local_ip;
}

const std::string& network_manager_t::get_local_ip() {
    return g_detected_local_ip;
}

// VERIFIED: LF2 0x00402b60
bool network_manager_t::initialize_subsystem() {
#if defined(_WIN32)
    WSADATA wsa_data;
    int err = WSAStartup(MAKEWORD(2, 2), &wsa_data);
    if (err != 0) {
        return false;
    }
#endif
    detect_local_ip();
    return true;
}

void network_manager_t::shutdown_subsystem() {
#if defined(_WIN32)
    WSACleanup();
#endif
}

void network_manager_t::set_non_blocking(intptr_t sock) {
#if defined(_WIN32)
    u_long mode = 1;
    ioctlsocket(static_cast<SOCKET>(sock), FIONBIO, &mode);
#else
    int flags = fcntl(static_cast<int>(sock), F_GETFL, 0);
    if (flags != -1) {
        fcntl(static_cast<int>(sock), F_SETFL, flags | O_NONBLOCK);
    }
#endif
}

bool network_manager_t::start_host(uint16_t port) {
    disconnect();

    initialize_subsystem();

    SOCKET listen_sock = socket(AF_INET, SOCK_STREAM, IPPROTO_TCP);
    if (listen_sock == INVALID_SOCKET) {
        return false;
    }

    int opt = 1;
    setsockopt(listen_sock, SOL_SOCKET, SO_REUSEADDR, (const char*)&opt, sizeof(opt));

    sockaddr_in server_addr{};
    server_addr.sin_family = AF_INET;
    server_addr.sin_addr.s_addr = INADDR_ANY;
    server_addr.sin_port = htons(port);

    if (bind(listen_sock, (sockaddr*)&server_addr, sizeof(server_addr)) == SOCKET_ERROR) {
        CLOSE_SOCKET(listen_sock);
        return false;
    }

    if (listen(listen_sock, 1) == SOCKET_ERROR) {
        CLOSE_SOCKET(listen_sock);
        return false;
    }

    set_non_blocking(static_cast<intptr_t>(listen_sock));

    m_listen_socket = static_cast<intptr_t>(listen_sock);
    m_port = port;
    m_mode = NetMode::HOST;
    m_connected = false;

    return true;
}

bool network_manager_t::connect_to_host(const std::string& host_ip, uint16_t port) {
    disconnect();

    initialize_subsystem();

    SOCKET client_sock = socket(AF_INET, SOCK_STREAM, IPPROTO_TCP);
    if (client_sock == INVALID_SOCKET) {
        return false;
    }

    sockaddr_in server_addr{};
    server_addr.sin_family = AF_INET;
    server_addr.sin_port = htons(port);

    if (inet_pton(AF_INET, host_ip.c_str(), &server_addr.sin_addr) <= 0) {
        // Fallback to gethostbyname
        struct hostent* he = gethostbyname(host_ip.c_str());
        if (!he) {
            CLOSE_SOCKET(client_sock);
            return false;
        }
        memcpy(&server_addr.sin_addr, he->h_addr_list[0], he->h_length);
    }

    if (connect(client_sock, (sockaddr*)&server_addr, sizeof(server_addr)) == SOCKET_ERROR) {
        CLOSE_SOCKET(client_sock);
        return false;
    }

    // Set non-blocking for gameplay lockstep
    set_non_blocking(static_cast<intptr_t>(client_sock));

    m_socket = static_cast<intptr_t>(client_sock);
    m_port = port;
    m_mode = NetMode::CLIENT;
    m_connected = true;

    return true;
}

void network_manager_t::disconnect() {
    if (m_socket != -1) {
        CLOSE_SOCKET(static_cast<SOCKET>(m_socket));
        m_socket = -1;
    }
    if (m_listen_socket != -1) {
        CLOSE_SOCKET(static_cast<SOCKET>(m_listen_socket));
        m_listen_socket = -1;
    }
    m_connected = false;
    m_mode = NetMode::OFFLINE;
}

std::string network_manager_t::build_exit_packet(const char* player_tag) {
    std::string pkt(LF2_EXIT_MSG);
    if (player_tag && player_tag[0] != '\0') {
        size_t tag_len = 0;
        while (tag_len < 4 && player_tag[tag_len] != '\0') {
            ++tag_len;
        }
        pkt.append(player_tag, tag_len);
    }
    return pkt;
}

// VERIFIED: LF2 0x00402d70
bool network_manager_t::close_and_exit(const net_session_state_t* session) {
    const bool had_active_socket = (m_socket != -1 && m_connected);
    if (had_active_socket) {
        const std::string exit_pkt = build_exit_packet(session ? session->local_player_tag : nullptr);
        send(static_cast<SOCKET>(m_socket),
             exit_pkt.data(),
             static_cast<int>(exit_pkt.size()),
             0);
    }
    disconnect();
    shutdown_subsystem();
    return had_active_socket;
}

net_handshake_77_t network_manager_t::build_host_handshake_77(const net_session_state_t& session) {
    net_handshake_77_t pkt{};
    std::memcpy(pkt.slot_mask, "11110000", 8);
    std::memset(pkt.padding_zeros, '0', sizeof(pkt.padding_zeros));

    for (int p = 0; p < 4; ++p) {
        char* dst = pkt.player_names + (p * 11);
        const char* src = session.local_player_names[p];
        int c = 0;
        while (c < 11 && src[c] != '\0') {
            dst[c] = src[c];
            ++c;
        }
        while (c < 11) {
            dst[c] = '_';
            ++c;
        }
    }
    pkt.null_terminator = '\0';
    return pkt;
}

void network_manager_t::apply_client_handshake_77(net_session_state_t& session,
                                                  const net_handshake_77_t& recv_pkt) {
    for (int i = 0; i < 4; ++i) {
        session.slot_map[i] = i + 1;
    }
    for (int i = 0; i < 8; ++i) {
        if (recv_pkt.slot_mask[i] == '1') {
            session.slot_map[i] = -1;
        }
    }
    for (int p = 0; p < 4; ++p) {
        const char* src = recv_pkt.player_names + (p * 11);
        for (int c = 0; c < 11; ++c) {
            session.remote_player_names[p][c] = (src[c] == '_') ? '\0' : src[c];
        }
        session.remote_player_names[p][11] = '\0';
    }
    session.connected_flag = 1;
}

// VERIFIED: LF2 0x00402ec0
bool network_manager_t::handle_socket_event(uint16_t event_mask,
                                            net_session_state_t& session,
                                            bool* out_remote_closed,
                                            net_handshake_77_t* out_host_pkt) {
    if (out_remote_closed) {
        *out_remote_closed = false;
    }

    switch (event_mask) {
        case LF2_FD_READ:
            return true;

        case LF2_FD_CONNECT:
            return true;

        case LF2_FD_CLOSE:
            if (out_remote_closed) {
                *out_remote_closed = true;
            }
            disconnect();
            return true;

        case LF2_FD_ACCEPT: {
            session.net_role = 2;
            if (!accept_connection()) {
                return false;
            }

            if (m_listen_socket != -1) {
                CLOSE_SOCKET(static_cast<SOCKET>(m_listen_socket));
                m_listen_socket = -1;
            }

            if (!send_handshake_14()) {
                return false;
            }

            net_handshake_77_t client_pkt{};
            int total = 0;
            char* buf = reinterpret_cast<char*>(&client_pkt);
            while (total < static_cast<int>(LF2_HANDSHAKE_77_LEN)) {
                fd_set read_fds;
                FD_ZERO(&read_fds);
                FD_SET(static_cast<SOCKET>(m_socket), &read_fds);
                timeval tv{ 2, 0 };
                int sel = select(static_cast<int>(m_socket) + 1, &read_fds, nullptr, nullptr, &tv);
                if (sel <= 0) {
                    return false;
                }
                int r = recv(static_cast<SOCKET>(m_socket),
                             buf + total,
                             static_cast<int>(LF2_HANDSHAKE_77_LEN) - total,
                             0);
                if (r <= 0) {
                    return false;
                }
                total += r;
            }

            const net_handshake_77_t host_pkt = build_host_handshake_77(session);
            if (out_host_pkt) {
                *out_host_pkt = host_pkt;
            }
            if (!send_slots_77(host_pkt)) {
                return false;
            }

            const uint8_t* prng_table = lf2_random_active_table();
            if (!send_prng_seed_3001(prng_table)) {
                return false;
            }

            apply_client_handshake_77(session, client_pkt);
            return true;
        }

        default:
            return false;
    }
}

bool network_manager_t::accept_connection() {
    if (m_listen_socket == -1) return false;

    sockaddr_in client_addr{};
    socklen_t addr_len = sizeof(client_addr);
    SOCKET accepted = accept(static_cast<SOCKET>(m_listen_socket),
                             (sockaddr*)&client_addr, &addr_len);
    if (accepted == INVALID_SOCKET) {
        return false;
    }

    set_non_blocking(static_cast<intptr_t>(accepted));
    m_socket = static_cast<intptr_t>(accepted);
    m_connected = true;
    return true;
}

static bool send_all_bytes(intptr_t sock_val, const char* data, int len) {
    if (sock_val == -1 || !data || len <= 0) return false;
    SOCKET s = static_cast<SOCKET>(sock_val);
    int total = 0;
    while (total < len) {
        int sent = send(s, data + total, len - total, 0);
        if (sent > 0) {
            total += sent;
            continue;
        }
        fd_set write_fds;
        FD_ZERO(&write_fds);
        FD_SET(s, &write_fds);
        timeval tv{ 2, 0 };
        int sel = select(static_cast<int>(s) + 1, nullptr, &write_fds, nullptr, &tv);
        if (sel <= 0) {
            return false;
        }
    }
    return true;
}

bool network_manager_t::send_handshake_14() {
    if (m_socket == -1) return false;
    char buf[14];
    std::memcpy(buf, "u can connect\0", 14);
    return send_all_bytes(m_socket, buf, 14);
}

bool network_manager_t::receive_handshake_14() {
    if (m_socket == -1) return false;
    char buf[14];
    int recvd = recv(static_cast<SOCKET>(m_socket), buf, 14, 0);
    if (recvd != 14) return false;
    return (std::memcmp(buf, "u can connect", 13) == 0);
}

bool network_manager_t::send_slots_77(const net_handshake_77_t& packet) {
    if (m_socket == -1) return false;
    return send_all_bytes(m_socket,
                          reinterpret_cast<const char*>(&packet),
                          static_cast<int>(LF2_HANDSHAKE_77_LEN));
}

bool network_manager_t::receive_slots_77(net_handshake_77_t& out_packet) {
    if (m_socket == -1) return false;
    int recvd = recv(static_cast<SOCKET>(m_socket),
                     reinterpret_cast<char*>(&out_packet),
                     LF2_HANDSHAKE_77_LEN, 0);
    return (recvd == static_cast<int>(LF2_HANDSHAKE_77_LEN));
}

bool network_manager_t::send_prng_seed_3001(const uint8_t* table_3000) {
    if (m_socket == -1 || !table_3000) return false;
    net_prng_seed_packet_t pkt{};
    pkt.tag = 0x01;
    std::memcpy(pkt.seed_table, table_3000, 3000);
    return send_all_bytes(m_socket,
                          reinterpret_cast<const char*>(&pkt),
                          static_cast<int>(LF2_PRNG_SEED_LEN));
}

bool network_manager_t::receive_prng_seed_3001(uint8_t* out_table_3000) {
    if (m_socket == -1 || !out_table_3000) return false;
    net_prng_seed_packet_t pkt{};
    int recvd = 0;
    char* buf = reinterpret_cast<char*>(&pkt);
    while (recvd < static_cast<int>(LF2_PRNG_SEED_LEN)) {
        int r = recv(static_cast<SOCKET>(m_socket), buf + recvd,
                     LF2_PRNG_SEED_LEN - recvd, 0);
        if (r <= 0) break;
        recvd += r;
    }
    if (recvd != static_cast<int>(LF2_PRNG_SEED_LEN)) return false;
    std::memcpy(out_table_3000, pkt.seed_table, 3000);
    return true;
}

int network_manager_t::receive_raw(char* buf, int max_len) {
    if (m_socket == -1 || !m_connected || !buf || max_len <= 0) {
        return -1;
    }
    return recv(static_cast<SOCKET>(m_socket), buf, max_len, 0);
}

bool network_manager_t::send_packet(const net_packet_t& packet) {
    if (m_socket == -1) return false;

    int sent = send(static_cast<SOCKET>(m_socket),
                    reinterpret_cast<const char*>(&packet),
                    LF2_PACKET_SIZE, 0);

    return (sent == static_cast<int>(LF2_PACKET_SIZE));
}

bool network_manager_t::receive_packet(net_packet_t& out_packet) {
    if (m_mode == NetMode::HOST && !m_connected && m_listen_socket != -1) {
        if (!accept_connection()) {
            return false;
        }
    }

    if (m_socket == -1 || !m_connected) return false;

    int total_read = 0;
    char* buf = reinterpret_cast<char*>(&out_packet);

    int read_bytes = recv(static_cast<SOCKET>(m_socket), buf, LF2_PACKET_SIZE, 0);
    if (read_bytes <= 0) {
        return false;
    }
    total_read += read_bytes;

    // Accumulate full 22-byte packet
    while (total_read < static_cast<int>(LF2_PACKET_SIZE)) {
        int more = recv(static_cast<SOCKET>(m_socket), buf + total_read,
                        LF2_PACKET_SIZE - total_read, 0);
        if (more <= 0) break;
        total_read += more;
    }

    return (total_read == static_cast<int>(LF2_PACKET_SIZE));
}

uint8_t network_manager_t::pack_input(const input_state_t& input) {
    uint8_t packed = NET_KEY_IDLE; // Base idle active bit 0 (1 + 2^(X+1))
    if (input.up)     packed |= NET_KEY_UP;
    if (input.right)  packed |= NET_KEY_RIGHT;
    if (input.attack) packed |= NET_KEY_ATTACK;
    if (input.jump)   packed |= NET_KEY_JUMP;
    if (input.defend) packed |= NET_KEY_DEFEND;
    if (input.down)   packed |= NET_KEY_DOWN;
    if (input.left)   packed |= NET_KEY_LEFT;
    return packed;
}

void network_manager_t::unpack_input(uint8_t packed, input_state_t& out_input) {
    out_input.up     = (packed & NET_KEY_UP) != 0;
    out_input.right  = (packed & NET_KEY_RIGHT) != 0;
    out_input.attack = (packed & NET_KEY_ATTACK) != 0;
    out_input.jump   = (packed & NET_KEY_JUMP) != 0;
    out_input.defend = (packed & NET_KEY_DEFEND) != 0;
    out_input.down   = (packed & NET_KEY_DOWN) != 0;
    out_input.left   = (packed & NET_KEY_LEFT) != 0;
}

uint8_t network_manager_t::compute_hp_checksum(const object_t* const* objects, int count) {
    if (!objects || count <= 0) return 1;

    int32_t hp_sum = 0;
    int limit = (count < 20) ? count : 20;
    for (int i = 0; i < limit; ++i) {
        if (objects[i]) {
            hp_sum += objects[i]->hp;
        }
    }
    return static_cast<uint8_t>(hp_sum - (hp_sum / 100) * 100 + 1);
}

void network_manager_t::init_packet(net_packet_t& pkt) {
    std::memset(&pkt, 0x01, 20);
    pkt.payload[4] = 0;
    pkt.payload[5] = 0;
}

void network_manager_t::encode_data_crc(net_packet_t& pkt, int32_t data_crc) {
    pkt.data_crc_lo = static_cast<uint8_t>(data_crc & 0xFF);
    pkt.data_crc_hi = static_cast<uint8_t>((data_crc + ((data_crc < 0) ? 0xFF : 0)) >> 8);
}

// COMPAT: LF2 0x0041c5f0
bool network_manager_t::exchange_lockstep(const net_packet_t& local_pkt, net_packet_t& out_remote_pkt) {
    if (m_socket == -1 || !m_connected) return false;

    // 0x0041C626: Switch socket to synchronous blocking mode for deterministic lockstep exchange
#if defined(_WIN32)
    u_long blocking_mode = 0;
    ioctlsocket(static_cast<SOCKET>(m_socket), FIONBIO, &blocking_mode);
#else
    int flags = fcntl(static_cast<int>(m_socket), F_GETFL, 0);
    if (flags != -1) {
        fcntl(static_cast<int>(m_socket), F_SETFL, flags & ~O_NONBLOCK);
    }
#endif

    auto recv_full_22 = [&](net_packet_t& pkt) -> bool {
        int total_read = 0;
        char* buf = reinterpret_cast<char*>(&pkt);
        while (total_read < static_cast<int>(LF2_PACKET_SIZE)) {
            fd_set read_fds;
            FD_ZERO(&read_fds);
            FD_SET(static_cast<SOCKET>(m_socket), &read_fds);
            timeval tv{ 5, 0 };
            int sel = select(static_cast<int>(m_socket) + 1, &read_fds, nullptr, nullptr, &tv);
            if (sel <= 0) return false;
            int more = recv(static_cast<SOCKET>(m_socket), buf + total_read,
                            LF2_PACKET_SIZE - total_read, 0);
            if (more <= 0) return false;
            total_read += more;
        }
        return true;
    };

    if (m_mode == NetMode::CLIENT) {
        if (!recv_full_22(out_remote_pkt)) {
            return false;
        }
        return send_packet(local_pkt);
    }
    if (!send_packet(local_pkt)) {
        return false;
    }
    return recv_full_22(out_remote_pkt);
}

SyncResult network_manager_t::verify_sync(const net_packet_t& local_pkt, const net_packet_t& remote_pkt) {
    // 0x0041CC27: Frame sequence check modulo 50 (Offset +9)
    if (local_pkt.seq_counter != remote_pkt.seq_counter) {
        return SyncResult::CONNECTION_LOST;
    }

    // 0x0041CC78: Version / Protocol tag check (Offset +11)
    if (local_pkt.version_tag != remote_pkt.version_tag) {
        return SyncResult::VERSION_MISMATCH;
    }

    // 0x0041CCB5: Deterministic HP cumulative checksum check (Offset +13)
    if (local_pkt.hp_checksum != remote_pkt.hp_checksum) {
        return SyncResult::DESYNCHRONIZATION;
    }

    // 0x0041CCCE: Data file checksum check (Offsets +14..+15)
    if (local_pkt.data_crc_lo != remote_pkt.data_crc_lo ||
        local_pkt.data_crc_hi != remote_pkt.data_crc_hi) {
        return SyncResult::DATA_MISMATCH;
    }

    return SyncResult::OK;
}

const char* network_manager_t::get_sync_error_string(SyncResult result) {
    switch (result) {
        case SyncResult::OK:
            return "OK";
        case SyncResult::CONNECTION_LOST:
            return "Connection Lost!";
        case SyncResult::VERSION_MISMATCH:
            return "Version not matched!";
        case SyncResult::DESYNCHRONIZATION:
            return "Synchronisation Error!";
        case SyncResult::DATA_MISMATCH:
            return "Data Error! You and your opponent have different set of data files.";
        default:
            return "Unknown Error";
    }
}

} // namespace lf2
