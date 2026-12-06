var xscale = image_xscale;

if (faceLeft)
    xscale = -image_xscale;

var yscale = image_yscale;

if (flip)
    yscale = -image_yscale;

if ((image_index % 1) == 0 && ((alarm[0] % 3) != 0 || alarm[0] > 60))
    draw_sprite_ext(sprite_index, image_index, x, y, xscale, yscale, image_angle, image_blend, image_alpha);
