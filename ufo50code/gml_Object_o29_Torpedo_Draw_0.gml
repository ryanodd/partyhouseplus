var flickerColor, flickerSpd;

if (onFire)
{
    isFlickering = true;
    flickerColor = global.palette[3];
    flickerSpd = 8;
}
else if (plantDisease)
{
    isFlickering = true;
    flickerColor = global.palette[11];
    flickerSpd = 8;
}
else
{
    isFlickering = false;
    flickerColor = false;
    flickerSpd = 8;
}

if (direction == 0)
    scrFlicker(id, flickerColor, flickerSpd, flickerSpd, x, y, 1, 1, 0);
else
    scrFlicker(id, flickerColor, flickerSpd, flickerSpd, x, y, -1, 1, 0);
