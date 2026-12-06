if (speed > 0.5)
    speed *= 0.9;
else
    speed = 0.5;

if (tFlash++ >= 20)
    tFlash = 0;

if (t++ == 15)
{
    t = 0;
    scrFX(sUFOThruster, 0.2, round(x - lengthdir_x(6, direction)), round(y - lengthdir_y(6, direction)));
    
    if (instance_exists(oEnemy))
    {
        var e = instance_nearest(x, y, oEnemy);
        
        if (point_distance(x, y, e.x, e.y) < 128)
        {
            aimDir = round(point_direction(x, y, e.x, e.y) / 45) * 45;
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
    }
}

if (place_meeting(x, y, oBlockPar) || place_meeting(x, y, oEnemy) || place_meeting(x, y, o38__hazard))
{
    instance_create(x, y, o38_UFOwpnBoom);
    instance_destroy();
}

if (tt++ >= 240)
    instance_destroy();
