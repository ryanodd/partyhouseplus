var xsp = lengthdir_x(dSpeed, dir) + lengthdir_x(sSpeed, dirSlide);
var ysp = lengthdir_y(dSpeed, dir) + lengthdir_y(sSpeed, dirSlide);

if (abs(ysp) < 2 || state == STATE_IN_AIR)
{
    dSpeed *= 0.95;
}
else
{
    scrInputClear();
    tCollisionShakeY = 5;
    
    with (o32_Mas)
    {
        scrSfx(soundPlayerWallBonk[scrIRandomRange(0, 2)], 30);
        statePortrait = PORTRAIT_BONK;
        tPortrait = 0;
    }
    
    hitDly = 8;
    
    if (state == STATE_DRIFT)
    {
        dirAim += dirSlide;
        dirAim = scrQuantize(dirAim, 45);
        dirAim = scrWrap(dirAim, 360);
        dirSlide = 0;
    }
    
    dir = point_direction(xx, yy, xx + xsp, yy - (ysp * 0.4));
    dir = scrWrap(dir, 360);
    dSpeed = point_distance(xx, yy, xx + xsp, yy - (ysp * 0.5));
    
    if (abs(angle_difference(dirAim, dir)) > 90 || state == STATE_SPIN_ATTACK)
    {
        spinOut = 30;
        sSpeed = 0;
        state = STATE_SPIN_OUT;
    }
    
    if (abs(angle_difference(dirAim, dir)) <= 90)
        dirAim = scrQuantize(dir, 45);
}
