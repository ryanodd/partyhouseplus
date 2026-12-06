if (hits == 0)
    draw_self();
else if (hits > 0)
    scrSpriteColored(sprite_index, image_index, x, y, 1, 1, 255);

draw_set_color(c_white);
scrSetFont(global.fontDefault);
draw_text(x, y, string(hits));
