if (iframes == 0 || (iframes % 6) > 2)
{
    if (t < 2)
        draw_sprite_ext(sprite_index, image_index, xt[3], yt[3], face, 1, 0, c_white, 1);
    
    draw_sprite_ext(sprite_index, image_index, x, y, face, 1, 0, c_white, 1);
}
