event_inherited();

if (state == 1)
{
    if ((t % 3) > 0)
    {
        xs = x + lengthdir_x(8, 202.5 + (dir * 22.5));
        ys = y + lengthdir_y(8, 202.5 + (dir * 22.5));
        draw_sprite(s31_FxWarn, t % 2, xs, ys);
    }
}
