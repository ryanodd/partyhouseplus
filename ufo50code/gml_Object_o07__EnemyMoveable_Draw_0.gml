if (scr07_CheckDrawOkay())
    exit;

if (faceLeft)
    image_xscale = -1;
else
    image_xscale = 1;

if (blink > 0)
{
    if (!blinkToggle)
        draw_self();
}
else
{
    draw_self();
}
