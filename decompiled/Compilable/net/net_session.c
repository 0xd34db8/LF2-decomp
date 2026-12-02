#include "legacy_types.h"
#include "legacy_globals.h"
#include "legacy_signatures.h"
#ifdef _WIN32
#include <windows.h>
#include <winsock.h>
#endif
#include <string.h>

/*
 * Virtual Addresses:
 *   - 0x00402D70: net_close_and_exit (FUN_00402d70)
 *   - 0x00402EC0: net_async_socket_msg (FUN_00402ec0)
 * Class / Subsystem: Network / Session Teardown & Async Handshake Dispatcher
 */

static void lf2_net_handshake_build_host(char out_send_pkt[77])
{
    static const char k_host_prefix[77] =
        "1111000000000000000000000000000000000000000000000000000000000000000000000000";

    memcpy(out_send_pkt, k_host_prefix, 77);
    memset(out_send_pkt + 32, '_', 45);
    for (int i = 0; i < 4; ++i) {
        const char *src = &DAT_0044fcc0[i * 11];
        char *dst = out_send_pkt + 32 + i * 11;
        for (int j = 0; j < 11; ++j) {
            dst[j] = src[j];
            if (src[j] == '\0') {
                break;
            }
        }
    }
    for (int i = 0; i < 44; ++i) {
        if (out_send_pkt[32 + i] == '\0') {
            out_send_pkt[32 + i] = '_';
        }
    }
    out_send_pkt[76] = '\0';
}

static void lf2_net_handshake_apply_client(const char recv_pkt[77])
{
    DAT_00450b4c[0] = 1;
    DAT_00450b4c[1] = 2;
    DAT_00450b4c[2] = 3;
    DAT_00450b4c[3] = 4;
    for (int i = 0; i < 8; ++i) {
        if (recv_pkt[i] == '1') {
            DAT_00450b4c[i] = -1;
        }
    }
    for (int i = 0; i < 44; ++i) {
        char c = recv_pkt[32 + i];
        DAT_0044fcc0[0x2c + i] = (c == '_') ? '\0' : c;
    }
    DAT_0044f1ae = 1;
}

void lf2_net_handshake_build_and_apply(const char recv_pkt[77], char out_send_pkt[77])
{
    lf2_net_handshake_build_host(out_send_pkt);
    lf2_net_handshake_apply_client(recv_pkt);
}

// FUNCTION: LF2 0x00402d70
void FUN_00402d70(void)
{
#ifdef _WIN32
    SOCKET s = DAT_0044f1b4;
    if (s != 0 && s != INVALID_SOCKET && DAT_0044f1b0 != 0) {
        char buf[256];
        memset(buf, 0, sizeof(buf));
        memcpy(buf, "Client want to EXIT.", 20);
        buf[20] = DAT_0044f208[0];
        buf[21] = DAT_0044f208[1];
        buf[22] = DAT_0044f208[2];
        buf[23] = DAT_0044f208[3];

        int len = (int)strlen(buf);
        if (sendto(s, buf, len, 0, (const struct sockaddr *)&DAT_0044f58c, 0x10) == -1) {
            MessageBoxA((HWND)0, "sendto()", "Error", 0);
            closesocket(DAT_0044f1b4);
            return;
        }
    }

    closesocket(DAT_0044f1b4);
    DAT_0044f1b4 = 0;
    DAT_0044f1b0 = 0;
    WSACleanup();
#endif
}

// FUNCTION: LF2 0x00402ec0
void FUN_00402ec0(HWND hwnd, uintptr_t sock_param, uint16_t event_code)
{
    (void)hwnd;
    (void)sock_param;
#ifdef _WIN32
    const char *msg = NULL;
    switch (event_code) {
    case 1: /* FD_READ */
        msg = "FD_READ";
        break;
    case 8: { /* FD_ACCEPT */
        DAT_0044f1af = 2;
        SOCKET client_sock = accept(DAT_0044f1b4, NULL, NULL);
        DAT_0044f46c = (uintptr_t)client_sock;
        if (client_sock == INVALID_SOCKET) {
            MessageBoxA((HWND)0, "Accpet() Error", "Error", 0);
            closesocket(client_sock);
            closesocket(DAT_0044f1b4);
            return;
        }
        closesocket(DAT_0044f1b4);
        send(client_sock, "u can connect", 0x0e, 0);

        char recv_pkt[77];
        memset(recv_pkt, 0, sizeof(recv_pkt));
        Sleep(3000);
        recv(client_sock, recv_pkt, 0x4d, 0);
        Sleep(500);

        char send_pkt[77];
        lf2_net_handshake_build_host(send_pkt);
        send(client_sock, send_pkt, 0x4d, 0);
        Sleep(500);
        send(client_sock, (const char *)DAT_0044ff90, 0xbb9, 0);

        lf2_net_handshake_apply_client(recv_pkt);
        return;
    }
    case 0x10: /* FD_CONNECT */
        msg = "FD_CONNECT";
        break;
    case 0x20: /* FD_CLOSE */
        msg = "FD_CLOSE";
        break;
    default:
        return;
    }

    MessageBoxA((HWND)0, msg, "Handle Message", 0);
#else
    (void)event_code;
#endif
}
