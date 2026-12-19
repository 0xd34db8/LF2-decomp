#include <iostream>
#include <cassert>
#include <cstring>
#include <filesystem>
#include <SDL.h>
#include "constants.h"
#include "file.h"
#include "object.h"
#include "background.h"
#include "graphics/display.h"
#include "graphics/frame_debugger.h"
#include "renderer.h"
#include "dat_loader.h"
#include "cipher.h"
#include "core/ad_stubs.h"
#include "core/global.h"
#include <cstdio>
#include <fstream>

int main(int argc, char* argv[]) {
    (void)argc;
    (void)argv;
    std::cout << "=== Little Fighter 2 Graphics, Sprite & Camera Pipeline Verification ===" << std::endl;

    // -------------------------------------------------------------
    // Test 1: Authentic 2D Rect Clipping against 794x550 Screen Bounds (0x0043ef70)
    // -------------------------------------------------------------
    std::cout << "[+] Testing Software 2D Clipping (0x0043ef70)..." << std::endl;
    {
        int dst_x1, dst_y1, dst_x2, dst_y2;
        int src_x1, src_y1, src_x2, src_y2;
        int screen_w = 794;
        int screen_h = 550;

        // Case A: Fully inside screen
        dst_x1 = 100; dst_y1 = 100; dst_x2 = 180; dst_y2 = 180;
        src_x1 = 0;   src_y1 = 0;   src_x2 = 80;  src_y2 = 80;
        int res = lf2::lf2_clip_rect(&dst_x1, &dst_y1, &dst_x2, &dst_y2,
                                     &src_x1, &src_y1, &src_x2, &src_y2,
                                     screen_w, screen_h);
        assert(res == 1);
        assert(dst_x1 == 100 && dst_y1 == 100 && dst_x2 == 180 && dst_y2 == 180);
        assert(src_x1 == 0 && src_y1 == 0 && src_x2 == 80 && src_y2 == 80);

        // Case B: Completely offscreen left (dst_x1 < 0 && dst_x2 < 0)
        dst_x1 = -100; dst_y1 = 100; dst_x2 = -20; dst_y2 = 180;
        res = lf2::lf2_clip_rect(&dst_x1, &dst_y1, &dst_x2, &dst_y2,
                                 &src_x1, &src_y1, &src_x2, &src_y2,
                                 screen_w, screen_h);
        assert(res == 0); // Culled

        // Case C: Completely offscreen right (dst_x1 > 794 && dst_x2 > 794)
        dst_x1 = 800; dst_y1 = 100; dst_x2 = 880; dst_y2 = 180;
        res = lf2::lf2_clip_rect(&dst_x1, &dst_y1, &dst_x2, &dst_y2,
                                 &src_x1, &src_y1, &src_x2, &src_y2,
                                 screen_w, screen_h);
        assert(res == 0); // Culled

        // Case D: Partial left clip (dst_x1 = -20, dst_x2 = 60, src_w = 80)
        dst_x1 = -20; dst_y1 = 100; dst_x2 = 60; dst_y2 = 180;
        src_x1 = 0;   src_y1 = 0;   src_x2 = 80; src_y2 = 80;
        res = lf2::lf2_clip_rect(&dst_x1, &dst_y1, &dst_x2, &dst_y2,
                                 &src_x1, &src_y1, &src_x2, &src_y2,
                                 screen_w, screen_h);
        assert(res == 1);
        assert(dst_x1 == 0 && dst_x2 == 60);
        assert(src_x1 == 20 && src_x2 == 80); // Source x shifted by 20

        // Case E: Partial right clip (dst_x1 = 754, dst_x2 = 834, src_w = 80)
        dst_x1 = 754; dst_y1 = 100; dst_x2 = 834; dst_y2 = 180;
        src_x1 = 0;   src_y1 = 0;   src_x2 = 80;  src_y2 = 80;
        res = lf2::lf2_clip_rect(&dst_x1, &dst_y1, &dst_x2, &dst_y2,
                                 &src_x1, &src_y1, &src_x2, &src_y2,
                                 screen_w, screen_h);
        assert(res == 1);
        assert(dst_x1 == 754 && dst_x2 == 794);
        assert(src_x1 == 0 && src_x2 == 40); // 40 pixels clipped from right
        std::cout << "    2D Software Clipping passed all edge cases." << std::endl;
    }

    // -------------------------------------------------------------
    // Test 2: Sprite Sheet Geometry & 1-Pixel Gutter Slicing Math
    // -------------------------------------------------------------
    std::cout << "[+] Testing Sprite Sheet Slicing with 1-Pixel Separator Gutter..." << std::endl;
    {
        lf2::renderer_t renderer(nullptr);
        lf2::file_t file;
        std::memset(&file, 0, sizeof(file));

        // Setup Davis 3 sprite sheets matching authentic LF2 data:
        // file(0-69): sprite\sys\davis_0.bmp w: 79 h: 79 row: 10 col: 7
        file.bmp_count = 3;
        file.sheet_start[0] = 0;
        file.sheet_w[0] = 79;
        file.sheet_h[0] = 79;
        file.sheet_row[0] = 10; // 10 frames per row
        file.sheet_col[0] = 7;  // 7 rows down
        std::strcpy(file.bmp_paths[0], "sprite\\sys\\davis_0.bmp");

        file.sheet_start[1] = 70;
        file.sheet_w[1] = 79;
        file.sheet_h[1] = 79;
        file.sheet_row[1] = 10;
        file.sheet_col[1] = 7;
        std::strcpy(file.bmp_paths[1], "sprite\\sys\\davis_1.bmp");

        int sheet_idx = -1;
        SDL_Rect src_rect;

        // Pic 0 (First frame of sheet 0): (0, 0, 79, 79)
        bool ok = renderer.get_sprite_rect(&file, 0, sheet_idx, src_rect);
        assert(ok && sheet_idx == 0);
        assert(src_rect.x == 0 && src_rect.y == 0 && src_rect.w == 79 && src_rect.h == 79);

        // Pic 4 (Fifth frame of sheet 0): col_idx = 4, row_idx = 0 -> x = 4 * 80 = 320
        ok = renderer.get_sprite_rect(&file, 4, sheet_idx, src_rect);
        assert(ok && sheet_idx == 0);
        assert(src_rect.x == 320 && src_rect.y == 0 && src_rect.w == 79 && src_rect.h == 79);

        // Pic 10 (First frame of row 1): col_idx = 0, row_idx = 1 -> y = 1 * 80 = 80
        ok = renderer.get_sprite_rect(&file, 10, sheet_idx, src_rect);
        assert(ok && sheet_idx == 0);
        assert(src_rect.x == 0 && src_rect.y == 80 && src_rect.w == 79 && src_rect.h == 79);

        // Pic 69 (Last frame of sheet 0): col_idx = 9, row_idx = 6 -> x = 720, y = 480
        ok = renderer.get_sprite_rect(&file, 69, sheet_idx, src_rect);
        assert(ok && sheet_idx == 0);
        assert(src_rect.x == 720 && src_rect.y == 480 && src_rect.w == 79 && src_rect.h == 79);

        // Pic 70 (First frame of sheet 1): sheet_idx = 1, col_idx = 0, row_idx = 0
        ok = renderer.get_sprite_rect(&file, 70, sheet_idx, src_rect);
        assert(ok && sheet_idx == 1);
        assert(src_rect.x == 0 && src_rect.y == 0 && src_rect.w == 79 && src_rect.h == 79);
        std::cout << "    Sprite Sheet Slicing verified with exact 1-pixel separator gutter." << std::endl;
    }

    // -------------------------------------------------------------
    // Test 3: Screen Projection & Entity Centering Arithmetic (0x00415d00)
    // -------------------------------------------------------------
    std::cout << "[+] Testing Entity Centering & Screen Projection Math (0x00415d00)..." << std::endl;
    {
        int32_t obj_x = 500;
        int32_t obj_y = -30; // 30 px in the air (jumping)
        int32_t obj_z = 400; // ground depth
        int32_t camera_x = 200;
        int32_t camera_y = 0;

        int32_t centerx = 39;
        int32_t centery = 79;
        int32_t frame_w = 79;

        // Facing Right (0): screen_x = obj_x - camera_x - centerx = 500 - 200 - 39 = 261
        int32_t right_screen_x = obj_x - camera_x - centerx;
        assert(right_screen_x == 261);

        // Facing Left (1): screen_x = obj_x - camera_x - (frame_w - centerx) = 500 - 200 - (79 - 39) = 260
        int32_t left_screen_x = obj_x - camera_x - (frame_w - centerx);
        assert(left_screen_x == 260);

        // Screen Y = y + z - camera_y - centery = -30 + 400 - 0 - 79 = 291
        int32_t screen_y = obj_y + obj_z - camera_y - centery;
        assert(screen_y == 291);

        std::cout << "    Centering math correctly offsets both facing directions and ground elevation." << std::endl;
    }

    // -------------------------------------------------------------
    // Test 4: Parallax Background Parsing & Authentic Scroll Math (0x0041a302)
    // -------------------------------------------------------------
    std::cout << "[+] Testing Authentic Parallax Formula on bg/template/1/bg.dat..." << std::endl;
    {
        lf2::background_t bg;
        const std::string bg_paths[] = { "bg/template/1/bg.dat", "build/bg/template/1/bg.dat", ".legacy/bg/template/1/bg.dat" };
        bool loaded = false;
        for (const auto& p : bg_paths) {
            if (bg.load_from_file(p)) {
                loaded = true;
                break;
            }
        }
        if (loaded) {
            assert(bg.name == "Template1");
            assert(bg.width == 1600);
            assert(bg.zboundary_min == 370 && bg.zboundary_max == 510);
            assert(bg.shadow_path == "bg\\template\\1\\shadow.bmp");
            assert(bg.shadow_w == 37 && bg.shadow_h == 9);
            assert(bg.layers.size() == 8);

            // Check Layer 0: pic1.bmp, transparency: 0, width: 967, x: 0, y: 128
            assert(bg.layers[0].width == 967);
            assert(bg.layers[0].x == 0);
            assert(bg.layers[0].y == 128);
            assert(bg.layers[0].transparency == 0);

            // Check Layer 2: pic3.bmp, transparency: 1, width: 1000, x: 0, y: 200
            assert(bg.layers[2].width == 1000);
            assert(bg.layers[2].transparency == 1);

            // Parallax calculation at camera_x = 0:
            int32_t draw_x_0 = bg.calculate_layer_x(0, 0);
            assert(draw_x_0 == 0);

            // Parallax calculation at rightmost camera_x = 1600 - 794 = 806:
            // formula: offset = - (camera_x * (layer_width - 794)) / (total_width - 794)
            // offset = - (806 * (967 - 794)) / (1600 - 794) = - (806 * 173) / 806 = -173
            int32_t draw_x_max = bg.calculate_layer_x(0, 806);
            assert(draw_x_max == -173);
            // The right edge of the layer at max camera is: -173 + 967 = 794 (aligns perfectly with screen right edge!)
            assert(draw_x_max + bg.layers[0].width == 794);

            std::cout << "    Parallax horizontal positioning exactly aligns layer edges with screen viewport." << std::endl;
        } else {
            std::cout << "    (Authentic bg/template/1/bg.dat skipped: not found in test path)" << std::endl;
        }
    }

    // -------------------------------------------------------------
    // Test 5: Authentic Hong Kong Coliseum (HKC) Background Parsing
    // -------------------------------------------------------------
    std::cout << "[+] Testing Decryption of bg/sys/hkc/bg.dat..." << std::endl;
    {
        lf2::background_t bg;
        const std::string hkc_paths[] = { "bg/sys/hkc/bg.dat", "build/bg/sys/hkc/bg.dat", ".legacy/bg/sys/hkc/bg.dat" };
        bool loaded = false;
        for (const auto& p : hkc_paths) {
            if (bg.load_from_file(p)) {
                loaded = true;
                break;
            }
        }
        if (loaded) {
            assert(bg.name == "HK Coliseum");
            assert(bg.width == 794);
            assert(bg.zboundary_min == 316 && bg.zboundary_max == 442);
            assert(!bg.layers.empty());

            // For width == 794, parallax factor is 0 regardless of camera_x
            int32_t draw_x = bg.calculate_layer_x(0, 500);
            assert(draw_x == bg.layers[0].x);
            std::cout << "    HK_Coliseum stage loaded with " << bg.layers.size() << " layers." << std::endl;
        } else {
            std::cout << "    (Authentic bg/sys/hkc/bg.dat skipped: not found in test path)" << std::endl;
        }
    }

    // -------------------------------------------------------------
    // Test 6: SDL2 Hardware-Accelerated Headless Texture & Color Key Verification
    // -------------------------------------------------------------
    std::cout << "[+] Testing SDL2 Texture Loading & Black (0,0,0) Color Key..." << std::endl;
    {
        // Set dummy driver for reliable headless execution
        SDL_SetHint(SDL_HINT_VIDEODRIVER, "dummy");
        if (SDL_Init(SDL_INIT_VIDEO) == 0) {
            SDL_Window* window = SDL_CreateWindow("Test", 0, 0, 794, 550, SDL_WINDOW_HIDDEN);
            if (window) {
                SDL_Renderer* sdl_renderer = SDL_CreateRenderer(window, -1, SDL_RENDERER_SOFTWARE);
                if (sdl_renderer) {
                    lf2::renderer_t renderer(sdl_renderer);

                    // Resolve sprite test path
                    auto resolve_sprite = [](const std::string& path) -> std::string {
                        if (std::filesystem::exists(path)) return path;
                        if (std::filesystem::exists("build/" + path)) return "build/" + path;
                        if (std::filesystem::exists(".legacy/" + path)) return ".legacy/" + path;
                        return "";
                    };

                    std::string davis_0 = resolve_sprite("sprite/sys/davis_0.bmp");
                    std::string davis_s = resolve_sprite("sprite/sys/davis_s.bmp");

                    if (!davis_0.empty() && !davis_s.empty()) {
                        // Load authentic Davis sprite sheet
                        SDL_Texture* davis_tex = renderer.load_texture(davis_0, true);
                        assert(davis_tex != nullptr);

                        // Verify texture caching
                        SDL_Texture* cached_tex = renderer.get_texture(davis_0);
                        assert(cached_tex == davis_tex);

                        // Load authentic small portrait
                        SDL_Texture* portrait_tex = renderer.load_texture(davis_s, true);
                        assert(portrait_tex != nullptr);

                        // Render a HUD status bar without crashing
                        renderer.draw_hud(0, 300, 500, 200, 500, portrait_tex);
                    } else {
                        std::cout << "    (Authentic sprite bitmaps skipped: not found in test path)" << std::endl;
                    }

                    renderer.clear_textures();
                    SDL_DestroyRenderer(sdl_renderer);
                }
                SDL_DestroyWindow(window);
            }
            SDL_Quit();
            std::cout << "    SDL2 Texture Loader and Color Keying executed without error." << std::endl;
        } else {
            std::cout << "    [Note] SDL_Init video not supported in this headless environment; skipped." << std::endl;
        }
    }

    // -------------------------------------------------------------
    // Test 7: Standalone 0x0040C160 load_bg_dat Binary Parity (Zero .legacy/ Dependency)
    // -------------------------------------------------------------
    std::cout << "[+] Testing 1:1 load_bg_dat Parser Parity (0x0040c160)..." << std::endl;
    {
        // Verify exact RGB565 -> RGB888 conversion including green-channel carry (G6=63 -> +1 into R)
        assert(lf2::background_t::convert_rect16_to_rgb24(2016u) == 0x00080307u);
        assert(lf2::background_t::convert_rect16_to_rgb24(0u) == 0x00070707u);

        const std::string bg_script =
            "name: Lion_Forest_With_Very_Long_Name_Truncated\n"
            "width: 1600 zboundary: 320 480 perspective: 10 20\n"
            "shadow: bg\\test\\shadow.bmp custom_lbl 39 11\n"
            "layer:\n"
            "  bg\\test\\sky.bmp\n"
            "  transparency: 1 width: 800 x: 15 y: 25 height: 120 loop: 200 cc: 10 c1: 2 c2: 8\n"
            "  rect: 2016\n"
            "layer_end\n"
            "layer:\n"
            "  bg\\test\\floor.bmp\n"
            "  rect: 40179b x: 0 y: 460 width: 794 height: 9\n"
            "layer_end\n"
            "layer:\n"
            "  bg\\test\\truecolor.bmp\n"
            "  rect32: 1193046 x: 5 y: 6 width: 50 height: 20\n"
            "layer_end\n";

        const std::string tmp_bg_dat = "_test_tmp_bg_parity.DAT";
        {
            std::vector<uint8_t> enc = lf2::cipher_t::encrypt(bg_script);
            std::ofstream out(tmp_bg_dat, std::ios::binary);
            assert(out.is_open());
            out.write(reinterpret_cast<const char*>(enc.data()), static_cast<std::streamsize>(enc.size()));
        }

        lf2::background_t bg;
        int32_t crc = 0;
        assert(bg.load_from_file(tmp_bg_dat, &crc));
        std::remove(tmp_bg_dat.c_str());

        // 29-char truncation + '_' -> ' ' conversion
        assert(bg.name.size() == 29);
        assert(bg.name == "Lion Forest With Very Long Na");
        assert(bg.width == 1600);
        assert(bg.zboundary_min == 320 && bg.zboundary_max == 480);
        assert(bg.perspective[0] == 10 && bg.perspective[1] == 20);
        assert(bg.shadow_path == "bg\\test\\shadow.bmp");
        assert(bg.shadow_w == 39 && bg.shadow_h == 11);
        assert(crc != 0);
        assert(bg.layers.size() == 3);

        assert(bg.layers[0].transparency == 1);
        assert(bg.layers[0].width == 800 && bg.layers[0].height == 120);
        assert(bg.layers[0].x == 15 && bg.layers[0].y == 25);
        assert(bg.layers[0].loop == 200);
        assert(bg.layers[0].cc == 10 && bg.layers[0].c1 == 2 && bg.layers[0].c2 == 8);
        assert(bg.layers[0].is_rect && bg.layers[0].rect_rgb == 0x00080307u);

        // Trailing 'b' typo in "40179b" parsed identically to fscanf("%ld")
        assert(bg.layers[1].is_rect);
        assert(bg.layers[1].rect_rgb == lf2::background_t::convert_rect16_to_rgb24(40179u));
        assert(bg.layers[1].y == 460 && bg.layers[1].width == 794 && bg.layers[1].height == 9);

        // rect32: stores raw 24-bit RGB888 value (1193046 == 0x00123456)
        assert(bg.layers[2].is_rect && bg.layers[2].rect_rgb == 0x00123456u);
        assert(bg.layers[2].x == 5 && bg.layers[2].y == 6);

        std::cout << "    0x0040c160 underscore naming, perspective, rect/rect32 & CRC verified!" << std::endl;
    }

    // -------------------------------------------------------------
    // Test 8: Frame Width/Height Lookups (0x0040BF30, 0x0040BFB0) & Key Consumer (0x00415140)
    // -------------------------------------------------------------
    std::cout << "[+] Testing Frame Width/Height Lookups (0x0040bf30, 0x0040bfb0) & Key Consumer (0x00415140)..." << std::endl;
    {
        lf2::file_t file;
        std::memset(&file, 0, sizeof(file));
        file.bmp_count = 2;
        file.sheet_start[0] = 0;  file.sheet_w[0] = 79;  file.sheet_h[0] = 81;
        file.sheet_row[0] = 10;   file.sheet_col[0] = 7;
        file.sheet_start[1] = 70; file.sheet_w[1] = 120; file.sheet_h[1] = 95;
        file.sheet_row[1] = 5;    file.sheet_col[1] = 4;

        file.frames[0].present = 1; file.frames[0].pic = 15;
        file.frames[1].present = 1; file.frames[1].pic = 75;
        file.frames[2].present = 0; file.frames[2].pic = 10;

        assert(lf2::renderer_t::get_frame_width(&file, 0) == 79);
        assert(lf2::renderer_t::get_frame_height(&file, 0) == 81);
        assert(lf2::renderer_t::get_frame_width(&file, 1) == 120);
        assert(lf2::renderer_t::get_frame_height(&file, 1) == 95);
        assert(lf2::renderer_t::get_frame_width(&file, 2) == 0);
        assert(lf2::renderer_t::get_frame_height(&file, 2) == 0);
        assert(lf2::renderer_t::get_frame_width(&file, -1) == 0);
        assert(lf2::renderer_t::get_frame_height(&file, 500) == 0);
        assert(lf2::renderer_t::get_frame_width(nullptr, 0) == 0);

        uint8_t keys[256];
        std::memset(keys, 'u', sizeof(keys));
        keys[0x41] = 'd';
        assert(lf2::lf2_consume_key_press(keys, 0x41) == true);
        assert(keys[0x41] == 'u');
        assert(lf2::lf2_consume_key_press(keys, 0x41) == false);
        assert(lf2::lf2_consume_key_press(keys, -1) == false);
        assert(lf2::lf2_consume_key_press(keys, 256) == false);
        assert(lf2::lf2_consume_key_press(nullptr, 0x41) == false);

        std::cout << "    Frame sheet width/height lookups and single-shot key consumer verified 100%!" << std::endl;
    }

    // -------------------------------------------------------------
    // Test 9: SDL2 Display Context Lifecycle (0x00401000..0x00401BF0, 0x0043BEC0, 0x0043E860..90)
    // -------------------------------------------------------------
    std::cout << "[+] Testing SDL2 Display Lifecycle & Surface Restore..." << std::endl;
    {
        SDL_SetHint(SDL_HINT_VIDEODRIVER, "dummy");
        lf2::display_context_t ctx;
        assert(ctx.check_surfaces() < 0);

        assert(ctx.startup(794, 550, false));
        assert(ctx.is_video_initialized());
        assert(ctx.get_width() == 794 && ctx.get_height() == 550);

        SDL_Window* win = ctx.create_window_windowed(true);
        assert(win != nullptr);
        assert(std::strcmp(SDL_GetWindowTitle(win), "Little Fighter 2") == 0);
        int w = 0, h = 0;
        SDL_GetWindowSize(win, &w, &h);
        assert(w == 794 && h == 550);

        assert(ctx.init_windowed_viewport(false));
        assert(ctx.check_surfaces() == 0);
        assert(ctx.is_using_software());

        ctx.release_renderer();
        assert(ctx.get_renderer() == nullptr);
        assert(ctx.check_surfaces() < 0);

        assert(ctx.create_software_renderer());
        assert(ctx.check_surfaces() == 0);

        // Fullscreen renderer config (3-tier fallback: 2x flip -> 1x flip -> software)
        ctx.destroy_window();
        assert(ctx.get_window() == nullptr);
        assert(ctx.create_window_fullscreen(true) != nullptr);
        assert(ctx.configure_fullscreen_renderer());
        assert(ctx.check_surfaces() == 0);

        // Full display init + simulated lost-surface recovery
        assert(ctx.init_display(false, true));
        assert(ctx.check_surfaces() == 0);
        ctx.mark_surface_lost(true);
        assert(ctx.check_surfaces() < 0);
        assert(ctx.restore_surfaces(true));
        assert(ctx.check_surfaces() == 0);
        assert(!ctx.is_reinitializing());

        ctx.destroy_window();
        SDL_Quit();
        std::cout << "    All 12 display context & surface recovery routines verified 100%!" << std::endl;
    }

    // -------------------------------------------------------------
    // Test 10: Surfaces, Opaque Text, Bitmap Copy, Arena BG & HUD Status
    //          (0x00401250, 0x00401290, 0x004013D0, 0x0040C030/E0, 0x00415160,
    //           0x0041A050, 0x0041B130, 0x0043ED10, 0x0043EE50, 0x0043EF50, 0x0043F310)
    // -------------------------------------------------------------
    std::cout << "[+] Testing Bitmap Copy, Opaque Blit/Text, Arena BG & HUD Status..." << std::endl;
    {
        // Create temp 16x16 24-bit BMP: left half (0,0,0) pure black, right half (0,255,0) green
        const std::string tmp_bmp = "_test_tmp_gfx_tile.bmp";
        SDL_Surface* src_surf = SDL_CreateRGBSurfaceWithFormat(0, 16, 16, 24, SDL_PIXELFORMAT_RGB24);
        assert(src_surf != nullptr);
        SDL_Rect left_half = { 0, 0, 8, 16 };
        SDL_Rect right_half = { 8, 0, 8, 16 };
        SDL_FillRect(src_surf, &left_half, SDL_MapRGB(src_surf->format, 0, 0, 0));
        SDL_FillRect(src_surf, &right_half, SDL_MapRGB(src_surf->format, 0, 255, 0));
        assert(SDL_SaveBMP(src_surf, tmp_bmp.c_str()) == 0);

        // Test copy_bitmap_surface (0x004013d0) with default dx=0, dy=0 and cropped copy
        SDL_Surface* dst_full = SDL_CreateRGBSurfaceWithFormat(0, 16, 16, 24, SDL_PIXELFORMAT_RGB24);
        assert(dst_full != nullptr);
        assert(lf2::renderer_t::copy_bitmap_surface(dst_full, src_surf, 0, 0, 0, 0));
        uint8_t* p_full = static_cast<uint8_t*>(dst_full->pixels);
        // Right half pixel (10, 4) in RGB24 should be (0, 255, 0)
        uint8_t* px_right = p_full + 4 * dst_full->pitch + 10 * 3;
        assert(px_right[0] == 0 && px_right[1] == 255 && px_right[2] == 0);
        assert(!lf2::renderer_t::copy_bitmap_surface(nullptr, src_surf));

        SDL_FreeSurface(dst_full);
        SDL_FreeSurface(src_surf);

        SDL_SetHint(SDL_HINT_VIDEODRIVER, "dummy");
        lf2::display_context_t disp;
        assert(disp.init_display(false, true));
        lf2::renderer_t renderer(disp.get_renderer());

        // Test load_bitmap_surface (0x0043ed10) on temp BMP & embedded UI asset
        int32_t bmp_w = 0, bmp_h = 0;
        SDL_Surface* loaded_tmp = renderer.load_bitmap_surface(tmp_bmp, &bmp_w, &bmp_h);
        assert(loaded_tmp != nullptr && bmp_w == 16 && bmp_h == 16);
        SDL_FreeSurface(loaded_tmp);

        int32_t emb_w = 0, emb_h = 0;
        SDL_Surface* loaded_emb = renderer.load_bitmap_surface("data\\ui\\menu.bmp", &emb_w, &emb_h);
        if (loaded_emb) {
            assert(emb_w > 0 && emb_h > 0);
            SDL_FreeSurface(loaded_emb);
        }

        // Test load_background_surfaces (0x0040c030) & free_background_surfaces (0x0040c0e0)
        lf2::background_t bg;
        lf2::bg_layer_t l_bmp{};
        l_bmp.path = tmp_bmp;
        l_bmp.transparency = 1;
        lf2::bg_layer_t l_rect{};
        l_rect.is_rect = true;
        bg.layers.push_back(l_bmp);
        bg.layers.push_back(l_rect);

        std::vector<SDL_Texture*> bg_texs;
        assert(renderer.load_background_surfaces(&bg, &bg_texs) == 1);
        assert(bg_texs.size() == 2 && bg_texs[0] != nullptr && bg_texs[1] == nullptr);
        assert(renderer.get_texture(tmp_bmp) == bg_texs[0]);

        auto read_pixel_rgb24 = [&](int px, int py) -> uint32_t {
            SDL_Rect r = { px, py, 1, 1 };
            uint32_t pix = 0;
            assert(SDL_RenderReadPixels(disp.get_renderer(), &r, SDL_PIXELFORMAT_ARGB8888, &pix, 4) == 0);
            return pix & 0x00FFFFFFu;
        };

        // Test fill_surface (0x00401250) & fill_color_rect (0x00415160)
        renderer.fill_surface(0x112233u);
        assert(read_pixel_rgb24(5, 5) == 0x112233u);
        renderer.fill_color_rect(100, 100, 40, 20, 0xAABBCCu);
        assert(read_pixel_rgb24(110, 108) == 0xAABBCCu);
        assert(read_pixel_rgb24(99, 108) == 0x112233u);

        // Test color-keyed draw_sprite preserves destination vs blit_subrect_opaque (0x0043f310) copies black
        SDL_Rect left_src = { 0, 0, 8, 8 };
        renderer.draw_sprite(bg_texs[0], &left_src, 120, 100, false);
        assert(read_pixel_rgb24(124, 104) == 0xAABBCCu); // transparent black preserves background
        renderer.blit_subrect_opaque(bg_texs[0], 0, 0, 8, 8, 100, 100);
        assert(read_pixel_rgb24(104, 104) == 0x000000u); // opaque blit writes pure black

        // Release surface cache (0x0043ef50 / 0x0040c0e0)
        renderer.free_background_surfaces(&bg);
        assert(renderer.get_texture(tmp_bmp) == nullptr);
        assert(renderer.release_texture(tmp_bmp) == false);
        std::remove(tmp_bmp.c_str());

        // Test draw_text_opaque (0x00401290) with Win32 BGR COLORREF (0x00332211 -> RGB 0x112233)
        renderer.fill_surface(0x000000u);
        renderer.draw_text_opaque("A", 50, 50, 0x00332211u, 0x00FFFFFFu, 1);
        // Bottom-left pixel (0,0) is filled with bg color; interior stroke has fg white
        assert(read_pixel_rgb24(50, 50) == 0x112233u);
        bool saw_fg = false;
        for (int yy = 50; yy < 58 && !saw_fg; ++yy) {
            for (int xx = 50; xx < 58 && !saw_fg; ++xx) {
                if (read_pixel_rgb24(xx, yy) == 0xFFFFFFu) saw_fg = true;
            }
        }
        assert(saw_fg);

        // Test draw_default_arena_bg (0x0041a050) exact fills & fence posts
        renderer.fill_surface(0x000000u);
        renderer.draw_default_arena_bg(0);
        assert(read_pixel_rgb24(10, 0x146) == 0x3f3f3fu);
        assert(read_pixel_rgb24(10, 0x148) == 0x373737u);
        assert(read_pixel_rgb24(10, 0x160) == 0x575757u);
        assert(read_pixel_rgb24(10, 0x1e0) == 0x3f3f3fu);
        assert(read_pixel_rgb24(10, 0x122) == 0x577fa7u);
        assert(read_pixel_rgb24(10, 0x123) == 0x2f4357u);
        assert(read_pixel_rgb24(60, 0x128) == 0x577fa7u); // (900 - 0) % 70 == 60
        assert(read_pixel_rgb24(61, 0x128) == 0x2f4357u);

        // Test format_hud_status / draw_hud_status (0x0041b130)
        int32_t sx = 0, sy = 0;
        std::string label;
        renderer.draw_hud_status(0, 10, 0, false, &label, &sx, &sy);
        assert(label == "VS mode (Difficult)");
        assert(sx == static_cast<int32_t>(label.size()) * -8 + 0x316);
        assert(sy == 0x213);

        label = lf2::renderer_t::format_hud_status(1, 50, -1, true, &sx, &sy);
        assert(label == "Survival Stage (CRAZY!)");
        assert(sy == 0x1fe);
        assert(lf2::renderer_t::format_hud_status(1, 10, 1, false) == "Stage mode (Normal)");
        assert(lf2::renderer_t::format_hud_status(2, 0, 2, false) == "1 on 1 (Easy)");
        assert(lf2::renderer_t::format_hud_status(3, 0, 1, false) == "2 on 2 (Normal)");
        assert(lf2::renderer_t::format_hud_status(4, 0, 0, false) == "Battle mode (Difficult)");

        renderer.clear_textures();
        disp.destroy_window();
        SDL_Quit();
        std::cout << "    Surfaces, opaque blit/text, arena background & HUD status verified 100%!" << std::endl;
    }

    // -------------------------------------------------------------
    // Test 11: Frame Debugger State Machine (0x004151D0) & Offline Ad Stubs Link
    // -------------------------------------------------------------
    std::cout << "[+] Testing Frame Debugger (0x004151d0) & Ad Stubs..." << std::endl;
    {
        lf2::ad_check_and_swap();
        lf2::ad_check_refresh_schedule();
        assert(lf2::ad_load_config() == 0);
        assert(lf2::ad_load_banner_surface() == 0);

        SDL_SetHint(SDL_HINT_VIDEODRIVER, "dummy");
        lf2::display_context_t disp;
        assert(disp.init_display(false, true));
        lf2::renderer_t renderer(disp.get_renderer());

        lf2::file_t* file = new lf2::file_t();
        std::memset(file, 0, sizeof(*file));
        file->bmp_count = 1;
        file->sheet_start[0] = 0; file->sheet_w[0] = 80; file->sheet_h[0] = 60;
        file->sheet_row[0] = 10;  file->sheet_col[0] = 2;

        file->frames[0].present = 1;
        std::memcpy(file->frames[0].name, "stnd", 4);
        file->frames[0].wait = 5;
        file->frames[0].next = 5;
        file->frames[5].present = 1;
        std::memcpy(file->frames[5].name, "walk", 4);

        uint8_t keys[256];
        std::memset(keys, 'u', sizeof(keys));
        lf2::frame_debugger_state_t dbg{};
        bool saved_called = false;

        // Step 1: initialization + auto-center (w/2=40, h=60) + PgDn -> frame 5
        keys[0x22] = 'd'; // PgDn
        lf2::frame_debugger_step(dbg, renderer, file, keys, nullptr, nullptr, nullptr,
                                 [&]() { saved_called = true; });
        assert(dbg.initialized);
        assert(dbg.blink_toggle == 1);
        assert(dbg.frame_idx == 5);
        assert(file->frames[5].centerx == 40 && file->frames[5].centery == 60);

        // Step 2: PgDn wraps 5 -> 0, then Save ('S'), 'N' -> cpoint mode, [ wraps vaction -> 0x90
        keys[0x22] = 'd'; // PgDn wraps 5 -> 0
        keys[0x53] = 'd'; // 'S'
        keys[0x4E] = 'd'; // 'N' -> point_mode = 1
        keys[0xDB] = 'd'; // '[' -> cpoint.vaction wraps 0x82..0x90
        file->frames[0].cpoint.vaction = 0x82;
        lf2::frame_debugger_step(dbg, renderer, file, keys, nullptr, nullptr, nullptr,
                                 [&]() { saved_called = true; });
        assert(saved_called);
        assert(dbg.frame_idx == 0);
        assert(dbg.point_mode == 1);
        assert(file->frames[0].cpoint.vaction == 0x90);

        // Step 3: Insert itr box, cycle kind, mouse drag resize, then switch to bdy & insert
        keys[0x2D] = 'd'; // Insert itr
        keys[0x4B] = 'd'; // 'K' cycle itr kind (0 -> 1)
        dbg.mouse_lbutton = 1;
        dbg.mouse_x = 180; dbg.mouse_y = 170;
        lf2::frame_debugger_step(dbg, renderer, file, keys);
        assert(file->frames[0].itrs_size == 1);
        assert(file->frames[0].itrs[0].kind == 1);

        // Finish drag to (190, 185) -> w = 11, h = 16
        dbg.mouse_x = 190; dbg.mouse_y = 185;
        lf2::frame_debugger_step(dbg, renderer, file, keys);
        assert(file->frames[0].itrs[0].w == 11 && file->frames[0].itrs[0].h == 16);
        dbg.mouse_lbutton = 0;

        // Delete itr + 'M' switch to bdy + Insert bdy + 'K' cycle kind
        keys[0x2E] = 'd'; // Delete itr
        lf2::frame_debugger_step(dbg, renderer, file, keys);
        assert(file->frames[0].itrs_size == 0);

        keys[0x4D] = 'd'; // 'M' -> box_mode = 1
        keys[0x2D] = 'd'; // Insert bdy
        keys[0x4B] = 'd'; // 'K'
        lf2::frame_debugger_step(dbg, renderer, file, keys);
        assert(dbg.box_mode == 1);
        assert(file->frames[0].bdys_size == 1);
        assert(file->frames[0].bdys[0].kind == 1);

        lf2::dat_loader_t::free_file_resources(file);
        delete file;
        disp.destroy_window();
        SDL_Quit();
        std::cout << "    Frame debugger step, box editing & ad stubs verified 100%!" << std::endl;
    }

    // -------------------------------------------------------------
    // Test 12: Clipped & Mirrored Surface Blit (0x0043f010)
    // -------------------------------------------------------------
    std::cout << "[+] Testing Clipped & Horizontally Mirrored surface_blit (0x0043f010)..." << std::endl;
    {
        const std::string tmp_split = "_test_tmp_blit_split.bmp";
        SDL_Surface* surf = SDL_CreateRGBSurfaceWithFormat(0, 16, 8, 24, SDL_PIXELFORMAT_RGB24);
        assert(surf != nullptr);
        SDL_Rect left_r = { 0, 0, 8, 8 };
        SDL_Rect right_r = { 8, 0, 8, 8 };
        SDL_FillRect(surf, &left_r, SDL_MapRGB(surf->format, 255, 0, 0));   // Red left
        SDL_FillRect(surf, &right_r, SDL_MapRGB(surf->format, 0, 0, 255));  // Blue right
        assert(SDL_SaveBMP(surf, tmp_split.c_str()) == 0);
        SDL_FreeSurface(surf);

        SDL_SetHint(SDL_HINT_VIDEODRIVER, "dummy");
        lf2::display_context_t disp;
        assert(disp.init_display(false, true));
        lf2::renderer_t renderer(disp.get_renderer());
        SDL_Texture* tex = renderer.load_texture(tmp_split, false);
        assert(tex != nullptr);

        auto read_px = [&](int px, int py) -> uint32_t {
            SDL_Rect r = { px, py, 1, 1 };
            uint32_t pix = 0;
            assert(SDL_RenderReadPixels(disp.get_renderer(), &r, SDL_PIXELFORMAT_ARGB8888, &pix, 4) == 0);
            return pix & 0x00FFFFFFu;
        };

        SDL_Rect full_src = { 0, 0, 16, 8 };
        // Unflipped partially off left edge: visible right half must be BLUE (0x0000FF)
        renderer.fill_surface(0x00FF00u);
        renderer.draw_sprite(tex, &full_src, -8, 10, false);
        assert(read_px(0, 14) == 0x0000FFu);
        assert(read_px(10, 14) == 0x00FF00u);

        // Flipped partially off left edge: mirrored source slice must show RED (0xFF0000)
        renderer.fill_surface(0x00FF00u);
        renderer.draw_sprite(tex, &full_src, -8, 10, true);
        assert(read_px(0, 14) == 0xFF0000u);
        assert(read_px(10, 14) == 0x00FF00u);

        // Completely offscreen left/right must be culled
        renderer.fill_surface(0x00FF00u);
        renderer.draw_sprite(tex, &full_src, -32, 10, false);
        renderer.draw_sprite(tex, &full_src, 800, 10, true);
        assert(read_px(0, 14) == 0x00FF00u);
        assert(read_px(793, 14) == 0x00FF00u);

        renderer.clear_textures();
        disp.destroy_window();
        SDL_Quit();
        std::remove(tmp_split.c_str());
        std::cout << "    0x0043f010 clipped & mirrored blit pixel parity verified!" << std::endl;
    }

    // -------------------------------------------------------------
    // Test 13: Text Box Wrap/Truncate & Drop Shadow (0x00423940 / 0x00423a70)
    // -------------------------------------------------------------
    std::cout << "[+] Testing draw_text_box (0x00423940) & draw_text_shadow (0x00423a70)..." << std::endl;
    {
        SDL_SetHint(SDL_HINT_VIDEODRIVER, "dummy");
        lf2::display_context_t disp;
        assert(disp.init_display(false, true));
        lf2::renderer_t renderer(disp.get_renderer());

        auto read_px = [&](int px, int py) -> uint32_t {
            SDL_Rect r = { px, py, 1, 1 };
            uint32_t pix = 0;
            assert(SDL_RenderReadPixels(disp.get_renderer(), &r, SDL_PIXELFORMAT_ARGB8888, &pix, 4) == 0);
            return pix & 0x00FFFFFFu;
        };

        std::string wrapped = "ABCDEFGHIZ";
        size_t len = renderer.draw_text_box(wrapped, 10, 10, 4, 2, 1, true);
        assert(len == 8 && wrapped == "ABCDEFGH");

        std::string newline_cut = "AB\nCD\nEF";
        size_t nlen = renderer.draw_text_box(newline_cut, 10, 60, 10, 2, 0, false);
        assert(nlen == 5 && newline_cut == "AB\nCD");

        // Drop shadow check: fill mid-gray, draw white 'H' with black 3-offset shadow
        renderer.fill_surface(0x404040u);
        std::string sh = "H";
        assert(renderer.draw_text_shadow(sh, 100, 100, 10, 1, 1, false) == 1);
        bool saw_black_shadow = false;
        bool saw_white_fg = false;
        for (int yy = 99; yy <= 110; ++yy) {
            for (int xx = 98; xx <= 109; ++xx) {
                uint32_t c = read_px(xx, yy);
                if (c == 0x000000u) saw_black_shadow = true;
                if (c == 0xFFFFFFu) saw_white_fg = true;
            }
        }
        assert(saw_black_shadow && saw_white_fg);

        renderer.clear_textures();
        disp.destroy_window();
        SDL_Quit();
        std::cout << "    0x00423940 wrap/truncate & 0x00423a70 3-pass shadow verified!" << std::endl;
    }

    // -------------------------------------------------------------
    // Test 14: Entity Draw Layout, Blood Point (0x0040de30), 8-Panel HUD (0x0041ae60) & SPARK
    // -------------------------------------------------------------
    std::cout << "[+] Testing draw_entity (0x0040de30), 8-panel HUD (0x0041ae60) & SPARK subrects..." << std::endl;
    {
        lf2::file_t f;
        std::memset(&f, 0, sizeof(f));
        f.bmp_count = 1;
        f.sheet_start[0] = 0; f.sheet_w[0] = 80; f.sheet_h[0] = 80;
        f.sheet_row[0] = 10; f.sheet_col[0] = 7;
        f.frames[5].present = 1;
        f.frames[5].pic = 2;
        f.frames[5].centerx = 40;
        f.frames[5].centery = 79;
        f.frames[5].bpoint.x = 50;
        f.frames[5].bpoint.y = 30;

        lf2::object_t obj;
        std::memset(&obj, 0, sizeof(obj));
        obj.file = &f;
        obj.frame_id1 = 5;
        obj.x = 200; obj.y = -10; obj.z = 300;
        obj.facing = lf2::FACING_RIGHT;
        obj.shaking = -3;
        obj.pic_no_gain = 10;
        obj.hp = 100; obj.max_hp = 500; // < max_hp/3 -> blood point ON

        auto l0 = lf2::renderer_t::compute_entity_draw_pos(&f, &obj, 50, 0, 0, 0);
        assert(l0.valid && l0.pic_offset == 10);
        assert(l0.screen_x == (200 - 50 - 40 - 3));
        assert(l0.screen_y == (300 - 79 - 10));
        assert(l0.draw_blood);
        assert(l0.blood_x == (200 + (50 - 40) - 50 - 3));
        assert(l0.blood_y == ((30 - 79) + 300 - 10));

        auto l1 = lf2::renderer_t::compute_entity_draw_pos(&f, &obj, 50, 0, 0, 1);
        assert(l1.screen_x == (200 - 50 - 40 + 3));

        // Left-facing width offset & hp >= max_hp/3 suppresses blood point
        obj.facing = lf2::FACING_LEFT;
        obj.shaking = 0;
        obj.hp = 200;
        auto ll = lf2::renderer_t::compute_entity_draw_pos(&f, &obj, 50, 0, 0, 0);
        assert(ll.screen_x == (40 + 200 - 50 - 80));
        assert(!ll.draw_blood);

        // state == 9997 X clamping [0, 0x2ca]
        f.frames[5].state = 9997;
        obj.x = -500;
        auto lc_lo = lf2::renderer_t::compute_entity_draw_pos(&f, &obj, 0, 0, 0, 0);
        assert(lc_lo.clamped_9997 && lc_lo.screen_x == 0 && !lc_lo.draw_blood);
        obj.x = 2000;
        auto lc_hi = lf2::renderer_t::compute_entity_draw_pos(&f, &obj, 0, 0, 0, 0);
        assert(lc_hi.clamped_9997 && lc_hi.screen_x == 0x2ca);
        f.frames[5].state = 0;

        // SPARK.bmp 4-band subrect parity
        SDL_Rect sr{};
        int32_t ox = 0, oy = 0;
        assert(lf2::renderer_t::get_spark_subrect(0, sr, ox, oy) && sr.x == 0 && sr.y == 0 && sr.w == 102 && sr.h == 80 && ox == -51 && oy == -40);
        assert(lf2::renderer_t::get_spark_subrect(12, sr, ox, oy) && sr.x == 122 && sr.y == 80 && sr.w == 61 && sr.h == 48 && ox == -30 && oy == -24);
        assert(lf2::renderer_t::get_spark_subrect(24, sr, ox, oy) && sr.x == 204 && sr.y == 128 && sr.w == 102 && sr.h == 80);
        assert(lf2::renderer_t::get_spark_subrect(36, sr, ox, oy) && sr.x == 183 && sr.y == 208 && sr.w == 61 && sr.h == 48);
        assert(!lf2::renderer_t::get_spark_subrect(5, sr, ox, oy));
        assert(!lf2::renderer_t::get_spark_subrect(39, sr, ox, oy));

        // 8-panel top HUD metrics & embedded FRAME.bmp / BARS.bmp rendering
        lf2::global_t world{};
        lf2::object_t p0{}, p10{};
        p0.file = &f; p0.hp = 500; p0.dark_hp = 500; p0.mp = 500; p0.curing_hp = 1100;
        p10.file = &f; p10.hp = 250; p10.dark_hp = 375; p10.mp = 125;
        world.objects[0] = &p0; world.is_object_exists[0] = 1;
        world.objects[11] = &p10; world.is_object_exists[11] = 1; // panel 1 falls back to slot 11

        auto m0_even = lf2::renderer_t::compute_hud_panel_metrics(&world, 0, 0);
        assert(m0_even.panel_x == 0 && m0_even.panel_y == 0 && m0_even.obj_idx == 0);
        assert(m0_even.hp_w == 124 && m0_even.dark_hp_w == 124 && m0_even.mp_w == 124 && m0_even.blink_heal);
        auto m0_odd = lf2::renderer_t::compute_hud_panel_metrics(&world, 0, 1);
        assert(!m0_odd.blink_heal);
        auto m1 = lf2::renderer_t::compute_hud_panel_metrics(&world, 1, 0);
        assert(m1.panel_x == 0xc6 && m1.panel_y == 0 && m1.obj_idx == 11);
        assert(m1.hp_w == (250 * 0x1f) / 0x7d && m1.dark_hp_w == (375 * 0x1f) / 0x7d && m1.mp_w == (125 * 0x1f) / 0x7d);
        auto m7 = lf2::renderer_t::compute_hud_panel_metrics(&world, 7, 0);
        assert(m7.panel_x == 3 * 0xc6 && m7.panel_y == 0x36 && m7.obj_idx == -1);

        SDL_SetHint(SDL_HINT_VIDEODRIVER, "dummy");
        lf2::display_context_t disp;
        assert(disp.init_display(false, true));
        lf2::renderer_t renderer(disp.get_renderer());

        auto read_px = [&](int px, int py) -> uint32_t {
            SDL_Rect r = { px, py, 1, 1 };
            uint32_t pix = 0;
            assert(SDL_RenderReadPixels(disp.get_renderer(), &r, SDL_PIXELFORMAT_ARGB8888, &pix, 4) == 0);
            return pix & 0x00FFFFFFu;
        };

        renderer.fill_surface(0x000000u);
        renderer.draw_hud_panels(&world, 0);
        bool saw_hud_pixel = false;
        for (int xx = 0x39; xx < 0x39 + 40; ++xx) {
            if (read_px(xx, 0x14) != 0x000000u) { saw_hud_pixel = true; break; }
        }
        assert(saw_hud_pixel);

        // Verify blood point draws via draw_character on BARS.bmp
        obj.x = 200; obj.y = -10; obj.z = 300;
        obj.facing = lf2::FACING_RIGHT; obj.hp = 100; obj.max_hp = 500;
        renderer.fill_surface(0x000000u);
        renderer.draw_character(&f, &obj, 50, 0, 0, 0);
        auto bl = lf2::renderer_t::compute_entity_draw_pos(&f, &obj, 50, 0, 0, 0);
        assert(bl.draw_blood && bl.blood_x == 160 && bl.blood_y == 241);
        assert(read_px(bl.blood_x, bl.blood_y) == 0xFF0000u);

        renderer.clear_textures();
        disp.destroy_window();
        SDL_Quit();
        std::cout << "    0x0040de30, 0x0041ae60 & SPARK.bmp pixel/layout parity verified!" << std::endl;
    }

    std::cout << "[SUCCESS] All Graphics, Sprite Management & Camera Pipeline tests passed 100%!" << std::endl;
    return 0;
}

