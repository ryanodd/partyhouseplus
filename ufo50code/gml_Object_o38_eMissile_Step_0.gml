if (!active)
{
    instance_destroy();
    exit;
}

if (speed > 0.5)
    speed = max(speed * 0.9, 0.5);

tFlash = (tFlash + 1) % 15;

if (tFlash == 0)
    iFlash = 0;
else if (tFlash == 5)
    iFlash = 2;

if (t++ == 20)
{
    t = 0;
    
    if (verify(oPlayer))
    {
        var _aimDir = round(point_direction(x, y, oPlayer.x, oPlayer.y) / 45) * 45;
        
        if (_aimDir == 180)
        {
            if (oPlayer.y < (y - 4))
                _aimDir -= 45;
            else if (oPlayer.y > (y + 4))
                _aimDir += 45;
        }
        
        var dirTest = scrAngleDiff(_aimDir, direction);
        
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
}

if (place_meeting(x, y, oBlockPar) || tt++ == 300)
{
    scr38_deathAnim(19, false);
    instance_destroy();
}
