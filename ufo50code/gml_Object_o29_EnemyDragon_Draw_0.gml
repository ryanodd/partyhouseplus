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
else if (hurtTimer)
{
    isFlickering = true;
    flickerColor = 16777215;
    flickerSpd = 6;
}
else if (state == EATING && timer >= 48)
{
    isFlickering = true;
    flickerColor = -1;
    flickerSpd = 8;
}
else
{
    isFlickering = false;
    flickerColor = false;
    flickerSpd = 8;
}

scrFlicker(id, flickerColor, flickerSpd, flickerSpd, x, y, faceDirection, 1, 0);
