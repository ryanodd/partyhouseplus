if (!scrTransitionDone())
    exit;

if (o10_Game.spawnBosses)
    exit;

if (faceLeft)
    image_yscale = -1;
else
    image_yscale = 1;

if (state != 0)
{
    if (((round(point_direction(x, y, o10_Player.x, o10_Player.y) / 45) * 45) % 90) == 45)
        image_index = 0;
    else
        image_index = 1;
    
    image_angle = round(point_direction(x, y, o10_Player.x, o10_Player.y) / 90) * 90;
}
else
{
    image_index = 0;
    image_angle = round(direction / 90) * 90;
}

if (state == 3 && moveCount <= 30)
    image_angle = (round(((-moveCount * 12) + spinStart + 180) / 90) * 90 * image_yscale) + (180 * faceLeft);

if (blink > 0)
{
    if (blinkToggle)
    {
    }
    else
    {
        draw_self();
    }
}
else
{
    draw_self();
}

image_angle = 0;
image_yscale = 1;
