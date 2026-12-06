event_inherited();

if (state < 0)
    exit;

if (photoed)
    exit;

if (tFlash++ == 3)
{
    tFlash = 0;
    
    if (iFlash == 0)
        iFlash = 2;
    else
        iFlash = 0;
}

var pp = scr46_ClosestPlayer(x, y);

if (verify(pp))
{
    aimDir = round(point_direction(x, y, pp.x, pp.y) / 45) * 45;
    
    if (aimDir == 180)
    {
        if (pp.y < (y - 4))
            aimDir -= 45;
        else if (pp.y > (y + 4))
            aimDir += 45;
    }
}

if (t++ == 20)
{
    t = 0;
    var dirTest = scrAngleDiff(aimDir, direction);
    
    if (dirTest < 0)
        direction -= 45;
    else if (dirTest > 0)
        direction += 45;
    
    direction = scrWrap(direction, 360);
    
    if ((direction % 90) == 0)
        image_index = 0;
    else
        image_index = 1;
}

if (place_meeting(x, y, oBlockPar))
{
    instance_destroy();
    exit;
}

if (tt++ == 300)
{
    instance_destroy();
    exit;
}

if (tThruster++ >= 15)
{
    tThruster = 0;
    scrFX(s46_MissileTrail, 1/3, round(x + lengthdir_x(-6, direction)), round(y + lengthdir_y(-6, direction)));
}
