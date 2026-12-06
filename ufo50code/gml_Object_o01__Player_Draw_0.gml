if (faceLeft)
    xscale = -image_xscale;
else
    xscale = image_xscale;

yscale = image_yscale;

if (chargeCount != chargeCountMax)
    blinkToggle = false;

if (!blinkToggle)
{
    draw_sprite_ext(sprite_index, image_index, x, y, xscale, yscale, image_angle, image_blend, image_alpha);
}
else
{
    scrSpriteColored(sprite_index, image_index, x, y, xscale, yscale, global.palette[22]);
    gpu_set_blendmode(bm_add);
    draw_sprite_ext(sprite_index, image_index, x, y, xscale, yscale, image_angle, image_blend, image_alpha);
    gpu_set_blendmode(bm_normal);
}
