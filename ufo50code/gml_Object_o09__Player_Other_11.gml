if (flaming)
    scr09_SetAnim(UnknownEnum.Value_15, 36, 37, -1);
else
    scr09_SetAnim(UnknownEnum.Value_15, 30, 30, -1);

flaming = false;

if (hspd < 0)
    faceLeft = false;
else if (hspd > 0)
    faceLeft = true;

if (z != 0)
    zVel = 1;
else
    zVel = 5;

stunCount = 0;
blinkToggle = false;
endCharge();

if (hp <= 0)
{
    floorCount = floorCountDead;
    alarm[11] = blinkTime;
}
else
{
    floorCount = floorCountHurt;
}

enum UnknownEnum
{
    Value_15 = 15
}
