if (phase == 2)
{
    if (t < 2)
    {
        draw_sprite(s03_Circle, 0, xx - 32, yy);
        draw_sprite(s03_Circle, 0, xx + 32, yy);
    }
    else if (t < 4)
    {
        draw_sprite(s03_Circle, 0, xx - 16, yy);
        draw_sprite(s03_Circle, 0, xx + 16, yy);
    }
    else
    {
        draw_sprite(s03_Circle, 0, xx, yy);
    }
}
