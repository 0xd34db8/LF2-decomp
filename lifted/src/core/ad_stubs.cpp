#include "core/ad_stubs.h"

namespace lf2 {

// Remote WinINet HTTP ad-banner downloading is intentionally disabled in the lifted SDL2 engine
// so the game runs 100% offline with zero external network telemetry or legacy HTTP calls.

// STUB: LF2 0x0043c0c0
int ad_http_download(const char* primary_url, const char* fallback_url, const char* out_filepath) {
    (void)primary_url;
    (void)fallback_url;
    (void)out_filepath;
    return 0;
}

// STUB: LF2 0x0043c240
uint32_t ad_thread_proc(void* param) {
    (void)param;
    return 0;
}

// STUB: LF2 0x0043c450
void ad_thread_start() {
}

// STUB: LF2 0x004236d0
void ad_check_and_swap() {
}

// STUB: LF2 0x004237e0
void ad_check_refresh_schedule() {
}

// STUB: LF2 0x0043c780
int ad_load_config() {
    return 0;
}

// STUB: LF2 0x0043cc60
int ad_load_banner_surface() {
    return 0;
}

// STUB: LF2 0x00423b00
void ad_banner_render(int* prev_lbutton) {
    (void)prev_lbutton;
}

// STUB: LF2 0x0043c4a0
int ad_banner_init() {
    return 0;
}

// STUB: LF2 0x0043c690
void ad_info_reset() {
}

// STUB: LF2 0x0043c710
void ad_info_save() {
}

} // namespace lf2
