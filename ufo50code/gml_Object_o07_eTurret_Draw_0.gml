if (scr07_CheckDrawOkay())
    exit;

if (turnCount > 0)
    image_index = 1;
else if (faceLeft)
    image_index = 0;
else
    image_index = 2;

if (blink > 0)
{
    if (!blinkToggle)
        draw_self();
}
else
{
    draw_self();
}
