#include "app.h"
#include <cstdio>
#include <filesystem>
#include <iostream>
#include <memory>
#include <string>
#include <vector>

int main(int argc, char* argv[]) {
    bool fullscreen = false;
    bool test_mode = false;
    int test_frames = 120; // 4 seconds at 30 FPS
    std::string verify_replay_path;
    std::string json_out_path;
    std::string data_dir_path;
    uint32_t max_frames = 0;

    for (int i = 1; i < argc; ++i) {
        std::string arg = argv[i];
        if (arg == "--fullscreen" || arg == "-f") {
            fullscreen = true;
        } else if (arg == "--test" || arg == "-t") {
            test_mode = true;
        } else if (arg == "--frames" && i + 1 < argc) {
            test_frames = std::stoi(argv[++i]);
            test_mode = true;
        } else if (arg == "--verify-replay" && i + 1 < argc) {
            verify_replay_path = argv[++i];
        } else if (arg == "--max-frames" && i + 1 < argc) {
            max_frames = static_cast<uint32_t>(std::stoul(argv[++i]));
        } else if (arg == "--json-out" && i + 1 < argc) {
            json_out_path = argv[++i];
        } else if (arg == "--data-dir" && i + 1 < argc) {
            data_dir_path = argv[++i];
        }
    }

    if (!verify_replay_path.empty()) {
        // Resolve paths BEFORE app->init(), which may switch CWD to exe_dir
        std::error_code ec;
        const std::filesystem::path abs_replay = std::filesystem::absolute(verify_replay_path, ec);
        const std::string resolved_replay = ec ? verify_replay_path : abs_replay.string();
        std::string resolved_json = json_out_path;
        if (!json_out_path.empty()) {
            const std::filesystem::path abs_json = std::filesystem::absolute(json_out_path, ec);
            if (!ec) resolved_json = abs_json.string();
        }
        std::filesystem::path resolved_data_dir;
        if (!data_dir_path.empty()) {
            const std::filesystem::path abs_data = std::filesystem::absolute(data_dir_path, ec);
            resolved_data_dir = ec ? std::filesystem::path(data_dir_path) : abs_data;
        }

        SDL_SetHint(SDL_HINT_VIDEODRIVER, "dummy");
        SDL_SetHint(SDL_HINT_AUDIODRIVER, "dummy");

        auto app = std::make_unique<lf2::app_t>();
        if (!app->init(lf2::WINDOW_WIDTH, lf2::WINDOW_HEIGHT, false, true)) {
            std::cerr << "[LF2 VERIFY ERROR] Failed to initialize headless app core!" << std::endl;
            return 1;
        }

        if (!resolved_data_dir.empty()) {
            const auto orig_cwd = std::filesystem::current_path(ec);
            std::filesystem::current_path(resolved_data_dir, ec);
            if (std::filesystem::exists("data/data.txt")) {
                app->load_game_manifest("data/data.txt", "data/stage.dat", false);
            } else if (std::filesystem::exists("data.txt")) {
                app->load_game_manifest("data.txt", "stage.dat", false);
            }
            if (!orig_cwd.empty()) {
                std::filesystem::current_path(orig_cwd, ec);
            }
        } else if (std::filesystem::exists("data/data.txt")) {
            app->load_game_manifest("data/data.txt", "data/stage.dat", false);
        }

        lf2::replay_verify_options_t opts{};
        opts.max_frames = max_frames;
        opts.record_frame_digests = true;
        lf2::replay_verify_report_t report{};
        const bool ok = app->verify_replay_file(resolved_replay, opts, report);

        if (!resolved_json.empty()) {
            if (!lf2::write_replay_verify_json(resolved_json, report)) {
                std::cerr << "[LF2 VERIFY ERROR] Failed to write JSON report: " << resolved_json << std::endl;
                app->shutdown();
                return 1;
            }
        }

        char digest_hex[32];
        std::snprintf(digest_hex, sizeof(digest_hex), "0x%016llx",
                      static_cast<unsigned long long>(report.final_state_digest));
        std::cout << "[LF2 VERIFY " << (ok ? "PASS" : "FAIL") << "] "
                  << resolved_replay
                  << " | frames=" << report.frames_executed << "/" << report.total_frames
                  << " | hp_checks=" << report.hp_checks_passed << " ok, " << report.hp_checks_failed << " fail"
                  << " | desync=" << report.first_desync_frame
                  << " | digest=" << digest_hex;
        if (!ok && !report.error_reason.empty()) {
            std::cout << " | reason=" << report.error_reason
                      << " (expected=" << report.expected_hp_sum
                      << ", actual=" << report.actual_hp_sum << ")";
        }
        std::cout << std::endl;

        app->shutdown();
        return ok ? 0 : 2;
    }

    std::cout << "==================================================" << std::endl;
    std::cout << " Little Fighter 2 - Modern C++ Source Lift" << std::endl;
    std::cout << " Authentic 1:1 Logic & SDL2 Modern Execution Core" << std::endl;
    std::cout << "==================================================" << std::endl;

    auto app = std::make_unique<lf2::app_t>();

    std::cout << "[LF2] Initializing Application Core (" 
              << lf2::WINDOW_WIDTH << "x" << lf2::WINDOW_HEIGHT << ")..." << std::endl;

    if (!app->init(lf2::WINDOW_WIDTH, lf2::WINDOW_HEIGHT, fullscreen, test_mode)) {
        std::cerr << "[LF2] Failed to initialize application!" << std::endl;
        return 1;
    }

    std::cout << "[LF2] Window & Renderer initialized successfully." << std::endl;
    std::cout << "[LF2] Fixed frame pacing: 33 ms (~30.3 FPS), 100 ms lag clamp." << std::endl;
    std::cout << "[LF2] Input mapping: 256-byte Win32-compatible key state table." << std::endl;

    if (test_mode) {
        std::cout << "[LF2] Running in automated verification test mode for " 
                  << test_frames << " frames..." << std::endl;

        // Verify initial input states
        for (int k = 0; k < 256; ++k) {
            if (app->get_key_state(static_cast<uint8_t>(k)) != 'u') {
                std::cerr << "[LF2 TEST ERROR] Key " << k << " state is not 'u'!" << std::endl;
                return 2;
            }
        }

        // Test cheat sequence "lf2.net" simulation
        const uint8_t cheat_keys[] = { 'L', 'F', '2', lf2::VK_LF2_OEM_PERIOD, 'N', 'E', 'T' };
        for (uint8_t key : cheat_keys) {
            SDL_Event down_event;
            down_event.type = SDL_KEYDOWN;
            if (key >= 'A' && key <= 'Z') {
                down_event.key.keysym.sym = SDLK_a + (key - 'A');
            } else if (key >= '0' && key <= '9') {
                down_event.key.keysym.sym = SDLK_0 + (key - '0');
            } else if (key == lf2::VK_LF2_OEM_PERIOD) {
                down_event.key.keysym.sym = SDLK_PERIOD;
            } else {
                down_event.key.keysym.sym = key;
            }
            down_event.key.keysym.scancode = SDL_SCANCODE_UNKNOWN;
            SDL_PushEvent(&down_event);

            SDL_Event up_event;
            up_event.type = SDL_KEYUP;
            up_event.key.keysym.sym = down_event.key.keysym.sym;
            up_event.key.keysym.scancode = SDL_SCANCODE_UNKNOWN;
            SDL_PushEvent(&up_event);
        }

        // Test cheat sequence "herofighter.com" simulation
        const uint8_t hero_keys[] = { 'H', 'E', 'R', 'O', 'F', 'I', 'G', 'H', 'T', 'E', 'R', lf2::VK_LF2_OEM_PERIOD, 'C', 'O', 'M' };
        for (uint8_t key : hero_keys) {
            SDL_Event down_event;
            down_event.type = SDL_KEYDOWN;
            if (key >= 'A' && key <= 'Z') {
                down_event.key.keysym.sym = SDLK_a + (key - 'A');
            } else if (key == lf2::VK_LF2_OEM_PERIOD) {
                down_event.key.keysym.sym = SDLK_PERIOD;
            } else {
                down_event.key.keysym.sym = key;
            }
            down_event.key.keysym.scancode = SDL_SCANCODE_UNKNOWN;
            SDL_PushEvent(&down_event);

            SDL_Event up_event;
            up_event.type = SDL_KEYUP;
            up_event.key.keysym.sym = down_event.key.keysym.sym;
            up_event.key.keysym.scancode = SDL_SCANCODE_UNKNOWN;
            SDL_PushEvent(&up_event);
        }

        // Test developer sequence "ABC"
        const uint8_t dev_keys[] = { 'A', 'B', 'C' };
        for (uint8_t key : dev_keys) {
            SDL_Event down_event;
            down_event.type = SDL_KEYDOWN;
            down_event.key.keysym.sym = SDLK_a + (key - 'A');
            down_event.key.keysym.scancode = SDL_SCANCODE_UNKNOWN;
            SDL_PushEvent(&down_event);

            SDL_Event up_event;
            up_event.type = SDL_KEYUP;
            up_event.key.keysym.sym = down_event.key.keysym.sym;
            up_event.key.keysym.scancode = SDL_SCANCODE_UNKNOWN;
            SDL_PushEvent(&up_event);
        }

        // Run for test_frames ticks
        uint32_t ticks_run = 0;
        uint32_t last_time = SDL_GetTicks();
        while (ticks_run < static_cast<uint32_t>(test_frames)) {
            app->process_events();

            uint32_t now = SDL_GetTicks();
            if (now - last_time >= lf2::TICK_STEP_BATTLE_MS) {
                last_time += lf2::TICK_STEP_BATTLE_MS;
                app->update();
                app->render();
                ticks_run++;
            }
            SDL_Delay(1);
        }

        if (!app->is_lf2net_unlocked()) {
            std::cerr << "[LF2 TEST ERROR] 'lf2.net' cheat was not triggered correctly!" << std::endl;
            return 3;
        }

        if (!app->is_herofighter_unlocked()) {
            std::cerr << "[LF2 TEST ERROR] 'herofighter.com' cheat was not triggered correctly!" << std::endl;
            return 4;
        }

        if (!app->is_dev_mode_enabled()) {
            std::cerr << "[LF2 TEST ERROR] 'ABC' developer mode cheat was not triggered correctly!" << std::endl;
            return 5;
        }

        std::cout << "[LF2 TEST SUCCESS] 'lf2.net' cheat successfully detected and unlocked!" << std::endl;
        std::cout << "[LF2 TEST SUCCESS] 'herofighter.com' cheat successfully detected and unlocked!" << std::endl;
        std::cout << "[LF2 TEST SUCCESS] 'ABC' developer mode cheat successfully detected and unlocked!" << std::endl;
        std::cout << "[LF2 TEST SUCCESS] Frame pacing and event loop executed " 
                  << ticks_run << " frames cleanly." << std::endl;

        app->shutdown();
        return 0;
    }

    std::cout << "[LF2] Starting game loop (Press Alt+Enter for Fullscreen, Close window to exit)..." << std::endl;
    app->run();

    std::cout << "[LF2] Shutting down application cleanly." << std::endl;
    app->shutdown();
    return 0;
}
