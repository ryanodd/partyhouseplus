if (state >= 50)
    draw_sprite_ext(sprite_index, image_index + 3, xPhantom, y, -face, 1, 0, c_white, 1);

event_inherited();
scr31_DrawBossHUD(bossName, life, lifeMax, 10);
