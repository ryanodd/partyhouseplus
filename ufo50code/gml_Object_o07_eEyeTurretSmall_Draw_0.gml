if (scr07_CheckDrawOkay())
    exit;

if (moveCount < 10)
    image_index = 1;
else
    image_index = 0;

if (blink > 0)
{
    if (!blinkToggle)
        draw_self();
}
else
{
    draw_self();
}
