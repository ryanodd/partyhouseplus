var flickerColor, flickerSpd;

if (invincibility)
{
    isFlickering = true;
    flickerColor = -1;
    flickerSpd = 6;
}
else if (onFire)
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
else if (inWater && o29_Game.oxygen <= 56)
{
    isFlickering = true;
    flickerColor = 16777215;
    flickerSpd = 8;
}
else
{
    isFlickering = false;
    flickerColor = false;
    flickerSpd = 8;
}

if (faceDirection == RIGHT)
    scrFlicker(id, flickerColor, flickerSpd, flickerSpd, x, y, 1, 1, 0);
else if (faceDirection == LEFT)
    scrFlicker(id, flickerColor, flickerSpd, flickerSpd, x, y, -1, 1, 0);
