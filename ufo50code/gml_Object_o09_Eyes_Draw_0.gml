if (!instance_exists(myPlayer))
    draw_sprite(sprite_index, 1, x, y);
else if (myPlayer.x < (x - 32))
    draw_sprite(sprite_index, 0, x, y);
else if (myPlayer.x > (x + 32))
    draw_sprite(sprite_index, 2, x, y);
else
    draw_sprite(sprite_index, 1, x, y);
