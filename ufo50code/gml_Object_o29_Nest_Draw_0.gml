var flickerColor = false;

if (onFire)
{
    isFlickering = true;
    flickerColor = global.palette[3];
    image_index = imageIndexBase;
}
else if (bonusCount <= 0)
{
    isFlickering = false;
    flickerColor = false;
    image_index = imageIndexBase + 2;
}
else if (timer >= (TIME_TO_SPAWN - 48))
{
    isFlickering = false;
    flickerColor = false;
    isFlickering = false;
    image_index = imageIndexBase + (floor((timer + 4) / 8) % 2);
}
else
{
    isFlickering = false;
    image_index = imageIndexBase;
}

if (dir == RIGHT)
    scrFlicker(id, flickerColor, 8, 8, x, y, 1, 1, 0);
else
    scrFlicker(id, flickerColor, 8, 8, x + 16, y, -1, 1, 0);
