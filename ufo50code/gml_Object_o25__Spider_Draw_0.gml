shakeX = 0;
shakeY = 0;

if (shakeCount > 0)
{
    shakeX = randSpace(2);
    shakeY = randSpace(2);
}

if (hp < 1)
    draw_sprite_part_ext(sprite_index, image_index, 0, top, sprite_width, sprite_height - top, (x - 16) + randSpace(1), (y - 16) + top + randSpace(1), image_xscale, image_yscale, image_blend, image_alpha);
else
    draw_sprite_ext(sprite_index, image_index, x + shakeX, y + shakeY, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
