if (state == 0)
{
    draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, rot, c_white, 1);
}
else
{
    var ii = t % 2;
    draw_sprite(sprite_index, 2, xd[ii], yd[ii]);
}
