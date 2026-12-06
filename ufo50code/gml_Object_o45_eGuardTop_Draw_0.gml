with (o45__Game)
{
    if (modeTransition != 0 || state == 31)
        exit;
}

event_inherited();

if (sleepCount > 0 && hp > 0)
    draw_sprite(s45_Alert, 1, x, y - 16);
