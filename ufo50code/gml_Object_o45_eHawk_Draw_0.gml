with (o45__Game)
{
    if (modeTransition != 0)
        exit;
}

var _ii = (dir * 2) + walkAnimToggle;

if (frame != -1)
    _ii = frame;

if (z != 0)
    draw_sprite(s45_Shadow, 0, x, y);

if (((mode == 10 && state == 5) || mode == 2) && sleepCount == 0)
{
    draw_sprite(sprite_index, _ii, x, y + z);
    exit;
}

if (mode == 0)
{
    draw_self();
}
else if (hp < 1 && speed == 0)
{
    draw_sprite(sprite_index, 8 - (2 * sign(z)), x, y + z);
}
else if (sleepCount > 0 && z == 0 && speed == 0)
{
    draw_sprite(sprite_index, 8, x, y + z);
}
else if (blink > 0)
{
    if (!blinkToggle)
        draw_sprite(sprite_index, _ii, x, y + z);
}
else
{
    draw_sprite(sprite_index, _ii, x, y + z);
}

if (sleepCount > 0 && hp > 0)
    draw_sprite(s45_Alert, 1, x, y - 24);
