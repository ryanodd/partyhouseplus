if (o10_Game.spawnBosses)
    exit;

if (faceLeft)
    image_xscale = -1;
else
    image_xscale = 1;

if (blink > 0)
{
    if (!blinkToggle && canSeeBody)
        draw_self();
}
else if (canSeeBody)
{
    draw_self();
}
