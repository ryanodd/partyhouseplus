if ((blink % 3) != 0)
    col = 16776960;
else
    col = 16777215;

if (faceLeft)
    draw_sprite_ext(sprite_index, image_index, x, y, -image_xscale, image_yscale, image_angle, col, image_alpha);
else
    draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, col, image_alpha);
