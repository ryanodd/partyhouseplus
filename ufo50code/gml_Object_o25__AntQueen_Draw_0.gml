if (hp < 1 && sprite_index == s25_AntRedQoQ)
{
    if (type == 1)
        draw_sprite_part_ext(sprite_index, image_index, 0, top, sprite_width, sprite_height - top, x + 32 + randSpace(1), (y - 32) + top + randSpace(1), -image_xscale, image_yscale, image_blend, image_alpha);
    else
        draw_sprite_part_ext(sprite_index, image_index, 0, top, sprite_width, sprite_height - top, (x - 32) + randSpace(1), (y - 32) + top + randSpace(1), image_xscale, image_yscale, image_blend, image_alpha);
}
else if (hp < 1)
{
    if (type == 1)
        draw_sprite_part_ext(sprite_index, image_index, 0, top, sprite_width, sprite_height - top, x + 16 + randSpace(1), (y - 16) + top + randSpace(1), -image_xscale, image_yscale, image_blend, image_alpha);
    else
        draw_sprite_part_ext(sprite_index, image_index, 0, top, sprite_width, sprite_height - top, (x - 16) + randSpace(1), (y - 16) + top + randSpace(1), image_xscale, image_yscale, image_blend, image_alpha);
}
else if (type == 1)
{
    draw_sprite_ext(sprite_index, image_index, x, y, -image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}
else
{
    draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}

if (o25__Game.versus && alarm[1] > -1)
{
    scrSetFont(global.fontTall);
    scrDrawTextCenteredPoint(string(ceil(alarm[1] / 60)), x, y - 32, 8);
    scrSetFont(global.fontDefault);
}
