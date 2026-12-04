#include "legacy_types.h"
#include "legacy_globals.h"
#include "legacy_signatures.h"

/*
 * Developer Frame / Hitbox / Point Debugger ('ABC' secret cheat toggle)
 * Extracted from LF2 v1.9c / v2.0a (0x004151d0).
 */

// FUNCTION: LF2 0x004151d0
void FUN_004151d0(file_t *file, file_t *heavy_file, file_t *light_file,
                  file_t *throw_file, void *unused_surface, void *save_ctx)
{
    (void)unused_surface;
    if (!file) return;

    DAT_0044f874 = (DAT_0044f874 + 1) & 1U;

    if (DAT_0044d01c == 1) {
        DAT_0044d01c = 0;
        void *cursor_mem = operator_new(0x1f50);
        if (cursor_mem == NULL) {
            DAT_0044f824 = 0;
        } else {
            void *saved_ecx = in_ECX;
            in_ECX = cursor_mem;
            DAT_0044f824 = FUN_0043ee50(0x40, "LF2_CURSOR2", 0);
            in_ECX = saved_ecx;
        }

        object_t *dbg_obj = (object_t *)operator_new(sizeof(object_t));
        if (dbg_obj != NULL) {
            void *saved_ecx = in_ECX;
            in_ECX = dbg_obj;
            FUN_004061d0();
            in_ECX = saved_ecx;
            dbg_obj->file = file;
        }
        DAT_0044f870 = dbg_obj;
    }

    if (FUN_00415140(0x22) != 0) {
        do {
            DAT_0044f86c = (DAT_0044f86c + 1 > 399) ? 0 : DAT_0044f86c + 1;
            in_ECX = file;
        } while (!FUN_0040d940(DAT_0044f86c));
    }

    if (FUN_00415140(0x21) != 0) {
        do {
            DAT_0044f86c = (DAT_0044f86c - 1 < 0) ? 399 : DAT_0044f86c - 1;
            in_ECX = file;
        } while (!FUN_0040d940(DAT_0044f86c));
    }

    if (FUN_00415140(0x41) != 0) {
        DAT_0044f868 = (DAT_0044f868 + 1) % 3;
    }
    if (FUN_00415140(0x53) != 0) {
        in_ECX = file;
        FUN_0040d0a0(save_ctx);
    }
    if (FUN_00415140(0x4d) != 0) {
        DAT_0044f864 = 1 - DAT_0044f864;
    }
    if (FUN_00415140(0x4e) != 0) {
        DAT_0044f860 = (DAT_0044f860 + 1) % 5;
    }

    object_t *dbg_obj = (object_t *)DAT_0044f870;
    if (FUN_00415140(0x0d) != 0 && dbg_obj != NULL) {
        dbg_obj->frame_id1 = (uint32_t)DAT_0044f86c;
        dbg_obj->wait_counter = 0;
    }

    if (dbg_obj != NULL) {
        in_ECX = dbg_obj;
        FUN_0040d960(0, 0);
    }

    int fid = DAT_0044f86c;
    if (fid < 0 || fid >= MAX_FRAMES) fid = 0;
    frame_t *cur = &file->frames[fid];

    if (DAT_0044f860 == 0) {
        if (FUN_00415140(0x26) != 0) cur->centery += 1;
        if (FUN_00415140(0x28) != 0) cur->centery -= 1;
        if (FUN_00415140(0x25) != 0) cur->centerx += 1;
        if (FUN_00415140(0x27) != 0) cur->centerx -= 1;
    } else if (DAT_0044f860 == 1) {
        if (FUN_00415140(0x43) != 0) {
            cur->cpoint.kind = (cur->cpoint.kind + 1) % 3;
        }
        if (DAT_0045539e == 'd') cur->cpoint.y -= 1;
        if (DAT_004553a0 == 'd') cur->cpoint.y += 1;
        if (DAT_0045539d == 'd') cur->cpoint.x -= 1;
        if (DAT_0045539f == 'd') cur->cpoint.x += 1;
        if (FUN_00415140(0xdb) != 0) {
            cur->cpoint.vaction -= 1;
            if (cur->cpoint.vaction < 0x82) cur->cpoint.vaction = 0x90;
        }
        if (FUN_00415140(0xdd) != 0) {
            cur->cpoint.vaction += 1;
            if (cur->cpoint.vaction > 0x90) cur->cpoint.vaction = 0x82;
        }
    } else if (DAT_0044f860 == 2) {
        if (FUN_00415140(0x57) != 0) {
            cur->wpoint.kind = (cur->wpoint.kind + 1) % 3;
        }
        if (cur->wpoint.x == 0 && cur->wpoint.y == 0 && fid > 0) {
            frame_t *prev = &file->frames[fid - 1];
            cur->wpoint.x = prev->wpoint.x;
            cur->wpoint.y = prev->wpoint.y;
            cur->wpoint.weaponact = prev->wpoint.weaponact;
        }
        if (DAT_0045539e == 'd') cur->wpoint.y -= 1;
        if (DAT_004553a0 == 'd') cur->wpoint.y += 1;
        if (DAT_0045539d == 'd') cur->wpoint.x -= 1;
        if (DAT_0045539f == 'd') cur->wpoint.x += 1;
        if (FUN_00415140(0xdb) != 0) {
            cur->wpoint.weaponact -= 1;
            if (DAT_0044f868 == 1) {
                cur->wpoint.weaponact = 10;
            } else if (DAT_0044f868 == 0 && (int)cur->wpoint.weaponact < 0x14) {
                cur->wpoint.weaponact = 0x23;
            }
        }
        if (FUN_00415140(0xdd) != 0) {
            cur->wpoint.weaponact += 1;
            if (DAT_0044f868 == 1) {
                cur->wpoint.weaponact = 10;
            } else if (DAT_0044f868 == 0 && (int)cur->wpoint.weaponact > 0x23) {
                cur->wpoint.weaponact = 0x14;
            }
        }
    } else if (DAT_0044f860 == 3) {
        if (DAT_0045539e == 'd') cur->opoint.y -= 1;
        if (DAT_004553a0 == 'd') cur->opoint.y += 1;
        if (DAT_0045539d == 'd') cur->opoint.x -= 1;
        if (DAT_0045539f == 'd') cur->opoint.x += 1;
    } else if (DAT_0044f860 == 4) {
        if (DAT_0045539e == 'd') cur->bpoint._unknown -= 1;
        if (DAT_004553a0 == 'd') cur->bpoint._unknown += 1;
        if (DAT_0045539d == 'd') cur->bpoint.y -= 1;
        if (DAT_0045539f == 'd') cur->bpoint.y += 1;
        if (FUN_00415140(0x42) != 0) {
            if (cur->bpoint.y == 0) {
                cur->bpoint.y = 1;
                if (fid > 0 && file->frames[fid - 1].bpoint.y > 0) {
                    cur->bpoint.y = file->frames[fid - 1].bpoint.y;
                    cur->bpoint._unknown = file->frames[fid - 1].bpoint._unknown;
                }
            } else {
                cur->bpoint.y = 0;
            }
        }
    }

    if (FUN_00415140(0x6b) != 0) cur->wait += 1;
    if (FUN_00415140(0x6d) != 0) {
        cur->wait -= 1;
        if (cur->wait == 0) cur->wait = 0;
    }

    if (DAT_0044f864 == 0) {
        if (FUN_00415140(0x2d) != 0) {
            cur->itrs_size += 1;
            if (cur->itrs_size == 1 || cur->itrs == NULL) {
                cur->itrs = (itr_t *)malloc(5 * sizeof(itr_t));
            }
            if (cur->itrs != NULL && cur->itrs_size <= 5) {
                itr_t *it = &cur->itrs[cur->itrs_size - 1];
                memset(it, 0, sizeof(*it));
                it->w = 10;
                it->h = 10;
            }
            DAT_0044f85c = (int)cur->itrs_size - 1;
        }
        if (FUN_00415140(0x2e) != 0 && (int)cur->itrs_size > 0) {
            int n = (int)cur->itrs_size;
            if (DAT_0044f85c < n - 1) {
                for (int k = DAT_0044f85c; k + 1 < n; ++k) {
                    cur->itrs[k] = cur->itrs[k + 1];
                }
            } else {
                DAT_0044f85c -= 1;
            }
            cur->itrs_size -= 1;
        }
        if (FUN_00415140(0x4b) != 0 && (int)cur->itrs_size > 0) {
            cur->itrs[DAT_0044f85c].kind = (cur->itrs[DAT_0044f85c].kind + 1) % 7;
        }
    } else if (DAT_0044f864 == 1) {
        if (FUN_00415140(0x2d) != 0) {
            cur->bdys_size += 1;
            if (cur->bdys_size == 1 || cur->bdys == NULL) {
                cur->bdys = (bdy_t *)malloc(5 * sizeof(bdy_t));
            }
            if (cur->bdys != NULL && cur->bdys_size <= 5) {
                bdy_t *bd = &cur->bdys[cur->bdys_size - 1];
                memset(bd, 0, sizeof(*bd));
                bd->w = 10;
                bd->h = 10;
            }
            DAT_0044f858 = (int)cur->bdys_size - 1;
        }
        if (FUN_00415140(0x2e) != 0 && (int)cur->bdys_size > 0) {
            int n = (int)cur->bdys_size;
            if (DAT_0044f858 < n - 1) {
                for (int k = DAT_0044f858; k + 1 < n; ++k) {
                    cur->bdys[k] = cur->bdys[k + 1];
                }
            } else {
                DAT_0044f858 -= 1;
            }
            cur->bdys_size -= 1;
        }
        if (FUN_00415140(0x4b) != 0 && (int)cur->bdys_size > 0) {
            cur->bdys[DAT_0044f858].kind = (cur->bdys[DAT_0044f858].kind + 1) & 3U;
        }
    }

    if (cur->centerx == 0 && cur->centery == 0) {
        in_ECX = file;
        cur->centerx = FUN_0040bf30(fid) / 2;
        in_ECX = file;
        cur->centery = FUN_0040bfb0(fid);
    }

    in_ECX = file;
    FUN_0040be70(200 - cur->centerx, 200 - cur->centery, fid, 0, 0, 0, (void *)DAT_00455608);

    char msg[300];
    sprintf(msg, "%d   %s", fid, cur->name);
    FUN_00401290((void *)DAT_00455608, msg, 0, 0xffffff, 200 - cur->centerx, 0xa6 - cur->centery);
    sprintf(msg, "wait: %d   next: %d", cur->wait, cur->next);
    FUN_00401290((void *)DAT_00455608, msg, 0, 0xffffff, 200 - cur->centerx, 0xb7 - cur->centery);

    if (dbg_obj != NULL) {
        int dbg_fid = (int)dbg_obj->frame_id1;
        if (dbg_fid >= 0 && dbg_fid < MAX_FRAMES) {
            frame_t *df = &file->frames[dbg_fid];
            in_ECX = file;
            FUN_0040be70(400 - df->centerx, 200 - df->centery, dbg_fid, 0, 0, 0, (void *)DAT_00455608);
        }
    }

    if ((int)cur->itrs_size > 0 && DAT_0044f864 == 0) {
        if (DAT_004527e4 == 1 && DAT_0044f854 == 0) {
            DAT_0044f85c = (DAT_0044f85c + 1) % (int)cur->itrs_size;
        }
        if (DAT_00457580 == 1) {
            if (DAT_0044f850 == 0) {
                DAT_0044f84c = DAT_004546f0;
                DAT_0044f848 = DAT_00453cdc;
            } else if (DAT_0044f850 == 1) {
                DAT_0044f844 = DAT_004546f0;
                DAT_0044f840 = DAT_00453cdc;
                int x0 = (DAT_004546f0 < DAT_0044f84c) ? DAT_004546f0 : DAT_0044f84c;
                int w0 = (DAT_004546f0 < DAT_0044f84c) ? (DAT_0044f84c - DAT_004546f0) : (DAT_004546f0 - DAT_0044f84c);
                int y0 = (DAT_00453cdc < DAT_0044f848) ? DAT_00453cdc : DAT_0044f848;
                int h0 = (DAT_00453cdc < DAT_0044f848) ? (DAT_0044f848 - DAT_00453cdc) : (DAT_00453cdc - DAT_0044f848);
                itr_t *it = &cur->itrs[DAT_0044f85c];
                it->x = cur->centerx - 200 + x0;
                it->y = cur->centery - 200 + y0;
                it->w = w0 + 1;
                it->h = h0 + 1;
            }
        }
        DAT_0044f850 = DAT_00457580;
        DAT_0044f854 = DAT_004527e4;
    }

    if ((int)cur->bdys_size > 0 && DAT_0044f864 == 1) {
        if (DAT_004527e4 == 1 && DAT_0044f83c == 0) {
            DAT_0044f858 = (DAT_0044f858 + 1) % (int)cur->bdys_size;
        }
        if (DAT_00457580 == 1) {
            if (DAT_0044f838 == 0) {
                DAT_0044f834 = DAT_004546f0;
                DAT_0044f830 = DAT_00453cdc;
            } else if (DAT_0044f838 == 1) {
                DAT_0044f82c = DAT_004546f0;
                DAT_0044f828 = DAT_00453cdc;
                int x0 = (DAT_004546f0 < DAT_0044f834) ? DAT_004546f0 : DAT_0044f834;
                int w0 = (DAT_004546f0 < DAT_0044f834) ? (DAT_0044f834 - DAT_004546f0) : (DAT_004546f0 - DAT_0044f834);
                int y0 = (DAT_00453cdc < DAT_0044f830) ? DAT_00453cdc : DAT_0044f830;
                int h0 = (DAT_00453cdc < DAT_0044f830) ? (DAT_0044f830 - DAT_00453cdc) : (DAT_00453cdc - DAT_0044f830);
                bdy_t *bd = &cur->bdys[DAT_0044f858];
                bd->x = cur->centerx - 200 + x0;
                bd->y = cur->centery - 200 + y0;
                bd->w = w0 + 1;
                bd->h = h0 + 1;
            }
        }
        DAT_0044f838 = DAT_00457580;
        DAT_0044f83c = DAT_004527e4;
    }

    if (DAT_0044f860 != 2 && DAT_0044f860 != 4) {
        if ((int)DAT_0044f874 > 0) {
            if (DAT_0044f864 == 0) {
                for (uint32_t i = 0; i < cur->bdys_size; ++i) {
                    bdy_t *bd = &cur->bdys[i];
                    FUN_00415160((bd->x - cur->centerx) + 200, (bd->y - cur->centery) + 200, bd->w, bd->h, 0xff);
                    FUN_00415160((bd->x - cur->centerx) + 0xc9, (bd->y - cur->centery) + 0xc9, bd->w - 2, bd->h - 2, 0x90);
                }
            }
            for (uint32_t i = 0; i < cur->itrs_size; ++i) {
                itr_t *it = &cur->itrs[i];
                FUN_00415160((it->x - cur->centerx) + 200, (it->y - cur->centery) + 200, it->w, it->h, 0xff0000);
                FUN_00415160((it->x - cur->centerx) + 0xc9, (it->y - cur->centery) + 0xc9, it->w - 2, it->h - 2, 0x900000);
            }
            if (DAT_0044f864 == 0 && (int)cur->itrs_size > 0) {
                itr_t *sel = &cur->itrs[DAT_0044f85c];
                FUN_00415160((sel->x - cur->centerx) + 200, (sel->y - cur->centery) + 200, sel->w, sel->h, 0xffffff);
                FUN_00415160((sel->x - cur->centerx) + 0xc9, (sel->y - cur->centery) + 0xc9, sel->w - 2, sel->h - 2, 0xc80000);
            }
            if (DAT_0044f864 == 1) {
                for (uint32_t i = 0; i < cur->bdys_size; ++i) {
                    bdy_t *bd = &cur->bdys[i];
                    FUN_00415160((bd->x - cur->centerx) + 200, (bd->y - cur->centery) + 200, bd->w, bd->h, 0xff);
                    FUN_00415160((bd->x - cur->centerx) + 0xc9, (bd->y - cur->centery) + 0xc9, bd->w - 2, bd->h - 2, 0x90);
                }
                if ((int)cur->bdys_size > 0) {
                    bdy_t *sel = &cur->bdys[DAT_0044f858];
                    FUN_00415160((sel->x - cur->centerx) + 200, (sel->y - cur->centery) + 200, sel->w, sel->h, 0xffffff);
                    FUN_00415160((sel->x - cur->centerx) + 0xc9, (sel->y - cur->centery) + 0xc9, sel->w - 2, sel->h - 2, 200);
                }
            }
        }
    }

    in_ECX = (void *)DAT_0044f824;
    FUN_0043f010(DAT_004546f0 - 10, DAT_00453cdc - 10, -1, 1, 0, (void *)DAT_00455608);

    if (DAT_0044f864 == 0) {
        if ((int)cur->itrs_size > 0) {
            sprintf(msg, "itr mode   no: %d   kind: %d", (int)cur->itrs_size, cur->itrs[DAT_0044f85c].kind);
        }
    } else if ((int)cur->bdys_size > 0) {
        sprintf(msg, "bdy mode   no: %d   kind: %d", (int)cur->bdys_size, cur->bdys[DAT_0044f858].kind);
    }
    FUN_00401290((void *)DAT_00455608, msg, 0, 0xffffff, 0, 0x32);

    if (DAT_0044f860 == 1) {
        sprintf(msg, "cpoint: %d  ", cur->cpoint.kind);
        FUN_00401290((void *)DAT_00455608, msg, 0, 0xffffff, 0, 0x46);
    } else if (DAT_0044f860 == 2) {
        sprintf(msg, "wpoint: %d  %d", cur->wpoint.kind, cur->wpoint.weaponact);
        FUN_00401290((void *)DAT_00455608, msg, 0, 0xffffff, 0, 0x46);
    } else if (DAT_0044f860 == 3) {
        sprintf(msg, "opoint: %d    ", cur->opoint.kind);
        FUN_00401290((void *)DAT_00455608, msg, 0, 0xffffff, 0, 0x46);
    } else if (DAT_0044f860 == 4) {
        sprintf(msg, "bpoint: %d  %d", cur->bpoint.y, cur->bpoint._unknown);
        FUN_00401290((void *)DAT_00455608, msg, 0, 0xffffff, 0, 0x46);
    }

    FUN_00415160(0xc2, 200, 0x0d, 1, 0xa514);
    FUN_00415160(200, 0xc2, 1, 0x0d, 0xa514);

    if (cur->opoint.kind != 0) {
        FUN_00415160((cur->opoint.x - cur->centerx) + 0xc2, (cur->opoint.y - cur->centery) + 200, 0x0d, 1, 0xf800);
        FUN_00415160((cur->opoint.x - cur->centerx) + 200, (cur->opoint.y - cur->centery) + 0xc2, 1, 0x0d, 0xf800);
    }

    if (cur->cpoint.kind != 0) {
        FUN_00415160((cur->cpoint.x - cur->centerx) + 0xc2, (cur->cpoint.y - cur->centery) + 200, 0x0d, 1, 0x7e0);
        FUN_00415160((cur->cpoint.x - cur->centerx) + 200, (cur->cpoint.y - cur->centery) + 0xc2, 1, 0x0d, 0x7e0);
        int vac = cur->cpoint.vaction;
        if (vac >= 0 && vac < MAX_FRAMES && file->frames[vac].cpoint.kind == 2) {
            bool flip = (cur->cpoint.cover / 10 != 1);
            in_ECX = file;
            int w_caught = FUN_0040bf30(vac);
            frame_t *cf = &file->frames[vac];
            int cx = flip
                ? ((cur->cpoint.x - cur->centerx) + 200 - w_caught + cf->cpoint.x)
                : (w_caught + ((cur->cpoint.x - cur->centerx) + 200 - cf->cpoint.x) - w_caught);
            int cy = (cur->cpoint.y - cur->centery) + 200 - cf->cpoint.y;
            in_ECX = file;
            FUN_0040be70(cx, cy, vac, 1, flip ? 1 : 0, 0, (void *)DAT_00455608);
        }
    }

    if (cur->wpoint.kind != 0) {
        if (cur->wpoint.kind == 2) {
            FUN_00415160((cur->wpoint.x - cur->centerx) + 0xc2, (cur->wpoint.y - cur->centery) + 200, 0x0d, 1, 0x1f);
            FUN_00415160((cur->wpoint.x - cur->centerx) + 200, (cur->wpoint.y - cur->centery) + 0xc2, 1, 0x0d, 0x1f);
        }
        if (cur->wpoint.kind == 1) {
            file_t *wf = (DAT_0044f868 == 0) ? heavy_file : ((DAT_0044f868 == 1) ? light_file : throw_file);
            uint32_t wfid = cur->wpoint.weaponact;
            if (wf != NULL && wfid < MAX_FRAMES) {
                int wx = (cur->wpoint.x - wf->frames[wfid].wpoint.x - cur->centerx) + 200;
                int wy = (cur->wpoint.y - wf->frames[wfid].wpoint.y - cur->centery) + 200;
                in_ECX = wf;
                FUN_0040be70(wx, wy, (int)wfid, 1, 0, 0, (void *)DAT_00455608);
            }
        }
    }

    if (cur->bpoint.y != 0) {
        FUN_00415160((cur->bpoint.y - cur->centerx) + 200, (cur->bpoint._unknown - cur->centery) + 200, 1, 3, 0xf800);
    }

    FUN_0043e940(DAT_00458348);
}
