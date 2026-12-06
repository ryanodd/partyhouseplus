superJoyEnabled = false;
blinkToggle = false;
endCharge();

if (!deathDrop)
{
    zeroSpeed();
    dashing = false;
    scr09_SetAnim(UnknownEnum.Value_13, 27, 28, 5);
    stunCount = 20;
    fallCount += 10;
    endCharge();
}

event_user(6);

enum UnknownEnum
{
    Value_13 = 13
}
