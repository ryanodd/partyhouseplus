if (sprite_index == s27_PlayerHappyWalk)
    draw_self();
else if (state > 2)
    draw_sprite(sprite_index, 7, x, y);
else if (state > 0)
    draw_sprite(sprite_index, (dir * 2) + walkAnimToggle, x, y);
else
    draw_self();
