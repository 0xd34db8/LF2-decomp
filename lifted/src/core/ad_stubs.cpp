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

} // namespace lf2
