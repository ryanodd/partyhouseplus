var flickerColor;

if (onFire)
{
    flickerColor = global.palette[3];
    isFlickering = true;
}
else if (hurtTimer)
{
    flickerColor = 16777215;
    isFlickering = true;
}
else
{
    flickerColor = false;
    isFlickering = false;
}

scrFlicker(id, flickerColor, 8, 8, x, y, 1, 1, 0);
