scr09_SetAnim(UnknownEnum.Value_15, 17, 17, -1);
zVel = 5;
stunCount = 0;

if (hp < 1)
{
    floorCount = floorCountDead;
    alarm[11] = blinkTime;
}
else
{
    floorCount = floorCountHurt;
}

image_yscale = 1;

if (hspeed < 0)
    faceLeft = false;
else
    faceLeft = true;

enum UnknownEnum
{
    Value_15 = 15
}
