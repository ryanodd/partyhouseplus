var flickerColor;

if (onFire)
{
    isFlickering = true;
    flickerColor = global.palette[3];
}
else
{
    isFlickering = false;
    flickerColor = false;
}

scrFlicker(id, flickerColor, 8, 8, round(x), y, faceDirection, 1, 0);
