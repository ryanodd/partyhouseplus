if (damageValue != 0 || (tDam % 3) == 0)
    event_inherited();

if (state == 1)
{
    if (t >= 105)
    {
        if ((t % 3) == 0)
            draw_sprite(sWCircle, 3, x + (10 * face), y - 1);
    }
}
