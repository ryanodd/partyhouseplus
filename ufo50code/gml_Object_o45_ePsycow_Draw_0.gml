with (o45__Game)
{
    if (modeTransition != 0)
        exit;
}

if (blink > 0)
{
    if (!blinkToggle)
        draw_sprite(sprite_index, image_index, x, y + ySin);
}
else
{
    draw_sprite(sprite_index, image_index, x, y + ySin);
}
