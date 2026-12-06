if (blink > 0 && blinkToggle)
    scrSpriteColored(sprite_index, n, x, y, image_xscale, image_yscale, 16777215);
else
    draw_sprite_ext(sprite_index, n, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
