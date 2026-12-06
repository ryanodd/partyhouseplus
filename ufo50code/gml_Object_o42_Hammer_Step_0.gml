if (disableAll)
    exit;

event_inherited();

if (justDeflected)
{
    justDeflected = false;
    deltaX *= -0.5;
    deltaY = -4;
    harm = HARMLESS;
    exit;
}

while (bbox_top < o42_Game.TOP_BOUNDARY)
{
    y++;
    aY++;
    deltaY *= 0.5;
}

while (bbox_left < o42_Game.LEFT_BOUNDARY && deltaX < 0)
{
    x++;
    aX++;
}

while (bboxRight() >= o42_Game.RIGHT_BOUNDARY && deltaX > 0)
{
    x--;
    aX--;
}

if (y >= 216)
    instance_destroy();
