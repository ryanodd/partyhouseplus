if (scr07_CheckDrawOkay())
    exit;

if (faceLeft)
    image_xscale = -1;
else
    image_xscale = 1;

if (blink > 0)
{
    if (blinkToggle)
    {
    }
    else
    {
        draw_sprite(sprite_index, weakSpot, x, y);
    }
}
else
{
    draw_sprite(sprite_index, weakSpot, x, y);
}
