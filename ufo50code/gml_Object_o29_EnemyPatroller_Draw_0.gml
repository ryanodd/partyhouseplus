var flickerColor;

if (onFire)
{
    isFlickering = true;
    flickerColor = global.palette[3];
}
else if (plantDisease)
{
    isFlickering = true;
    flickerColor = global.palette[11];
}
else
{
    isFlickering = false;
    flickerColor = false;
}

scrFlicker(id, flickerColor, 8, 8, x, y, faceDirection, 1, 0);
