draw_self();

if (human)
{
    if (global.language == global.LANG_JAPANESE)
        draw_sprite(s28_PSign, num + 2, x, y - 10);
    else
        draw_sprite(s28_PSign, num, x, y - 10);
    
    if (!tDraw == 0)
    {
        draw_sprite(s28_Arrow, 0, x - rombo, y);
        draw_sprite_ext(s28_Arrow, 0, x + rombo, y, -1, 1, 0, c_white, 1);
    }
}
