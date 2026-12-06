with (o45__Game)
{
    if (modeTransition != 0)
        exit;
}

if (blink > 0)
{
    if (blinkToggle || alarm[10] > 60)
        draw_self();
    else
        draw_sprite(s45_eNukeBlink, image_index, x, y);
}
else
{
    draw_self();
}
