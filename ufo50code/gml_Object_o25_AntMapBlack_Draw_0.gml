if (type == 1)
{
    shader_set(shColorReplaceBlend);
    shader_set_uniform_color(hnd_colorIn, colorIn, 1);
    shader_set_uniform_color(hnd_colorOut, colorOut, 1);
    shader_set_uniform_f(hnd_colorTolerance, 0.1, 0.1, 0.1, 1);
    shader_set_uniform_f(hnd_blend, 1);
}

if (faceLeft)
    draw_sprite_ext(sprite_index, image_index, x, y, -image_xscale, image_yscale, image_angle, image_blend, image_alpha);
else
    draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);

if (type == 1)
    shader_reset();
