if (global.halfTime)
{
    n = (td + 1) * 3;
    draw_sprite_ext(sprite_index, imgd[n], xd[n], yd[n], face, 1, 0, c_white, 1);
}

draw_sprite_ext(sprite_index, image_index, x, y, face, 1, 0, c_white, 1);
