if (scr07_CheckEnemyFreeze(true, true, false))
{
    if (verify(o07_Player))
    {
        x = lerp(xstart, o07_Player.x + (cos(angle) * dist), 1 - hackingLerp);
        y = lerp(ystart, o07_Player.y + (sin(angle) * dist), 1 - hackingLerp);
    }
    
    exit;
}

if (verify(isHacking))
{
    hackingLerp = approach(hackingLerp, 1, 0.1);
    x = lerp(x, isHacking.x, hackingLerp);
    y = lerp(y, isHacking.y, hackingLerp);
    xstart = isHacking.x;
    ystart = isHacking.y;
    
    if (hackingLerp == 1)
    {
        var _onHack = false;
        
        with (isHacking)
        {
            if (other.hackingProg++ < 100 && scrOnScreenEx(8) && visible)
                _onHack = true;
        }
        
        if (!_onHack)
        {
            if (!(isHacking.object_index == o07_eBossFlip || isHacking.object_index == o07_eBossX_Phase1 || isHacking.object_index == o07_eBossX_Phase2 || isHacking.object_index == o07_eBossX_Phase3 || isHacking.object_index == o07_eWallCrawlBig || isHacking.object_index == o07_eBossBig || isHacking.object_index == o07_eBossHang || isHacking.object_index == o07_eBossWiz || isHacking.object_index == o07_eBossX_Phase3_Head) && isHacking.weakSpot == 0)
                isHacking.hp -= damage * 15;
            
            isHacking = -4;
            xstart = x;
            ystart = y;
        }
    }
}
else
{
    hackingLerp = approach(hackingLerp, 0, 0.05);
    isHacking = -4;
    hackingProg = approach(hackingProg, 0, 1);
}

if (verify(o07_Player))
{
    x = lerp(xstart, o07_Player.x + (cos(angle) * dist), 1 - hackingLerp);
    y = lerp(ystart, o07_Player.y + (sin(angle) * dist), 1 - hackingLerp);
    
    if (o07_Player.firingDelay > 0)
        angleSpeed = approach(angleSpeed, 1 * angleDir, 0.5);
    else
        angleSpeed = approach(angleSpeed, 3 * angleDir, 0.2);
    
    angle += degtorad(angleSpeed);
}
else
{
    instance_destroy();
}
