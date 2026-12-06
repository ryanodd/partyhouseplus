draw_sprite(s27_pShadow, 0, x, y);

if (sprite_index == s27_PlayerBump)
    draw_sprite(sprite_index, dir, x, y - z);
else
    draw_sprite(sprite_index, (dir * 2) + walkAnimToggle, x, y);
