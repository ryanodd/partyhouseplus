with (o45__Game)
{
    if (modeTransition != 0)
        exit;
}

if (hp < 1 && speed == 0)
{
    draw_sprite(sprite_index, 8, x, y);
}
else if (sleepCount > 0 && speed == 0)
{
    draw_sprite(sprite_index, 8, x, y);
}
else if (blink > 0)
{
    if (!blinkToggle)
        draw_sprite(sprite_index, (dir * 2) + walkAnimToggle, x, y);
}
else
{
    draw_sprite(sprite_index, (dir * 2) + walkAnimToggle, x, y);
}
