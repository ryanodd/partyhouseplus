if (state == 2)
{
    if (sTot[num] != 0 && (t % 4) < 2)
    {
        for (var i = 0; i < sTot[num]; i++)
        {
            var _s = object_get_sprite(eSpawn[num][i]);
            draw_sprite_ext(_s, 0, xSpawn[num][i], ySpawn[num][i], fSpawn[num][i], 1, 0, c_white, 1);
        }
    }
}

if (state == 7)
    draw_clear_alpha(c_black, 1);
