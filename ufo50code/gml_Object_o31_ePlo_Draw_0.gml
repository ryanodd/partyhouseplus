draw_sprite(s31_ePloTank, image_index, x, y);
draw_sprite(s31_ePloTread, iTread, x - 24, y);
draw_sprite(s31_ePloTread, iTread, x + 64, y);
event_inherited();

if (shotState == 1)
{
    if ((t2 % 3) > 0)
    {
        draw_sprite(s31_FxWarn, t2 % 2, x + 12, y + 48);
        draw_sprite(s31_FxWarn, t2 % 2, x + 52, y + 48);
    }
}
