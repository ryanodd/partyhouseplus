if (faceLeft)
    xscale = -1;
else
    xscale = 1;

if (blinkToggle || dead)
    draw_sprite_ext(sprite_index, animState, x, y, xscale, image_yscale, image_angle, image_blend, image_alpha);
