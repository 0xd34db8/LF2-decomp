#pragma once

#include <cstdint>

namespace lf2 {

// Remote WinINet ad-banner fetching (littlefighter.com/_ad, lf2.net/_ad) is intentionally
// disabled in the modern offline SDL2 source lift.
int ad_http_download(const char* primary_url, const char* fallback_url, const char* out_filepath);
uint32_t ad_thread_proc(void* param);
void ad_thread_start();
void ad_check_and_swap();
void ad_check_refresh_schedule();
int ad_load_config();
int ad_load_banner_surface();

} // namespace lf2
