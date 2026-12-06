if (!active)
    exit;

var _wholeStep = x == floor(x) && y == floor(y);
var _alignedWithTile = (x - 8) == ((x - 8) & -16) && (y - 8) == (y & -16);

if (slowCount > 0)
{
    slowCount--;
    speed = origSpeed / 2;
    image_speed = 0.1;
}
else if (flying || _wholeStep)
{
    speed = origSpeed;
    image_speed = 0.2;
}

if (flammable > 0)
    flammable--;

if (follow)
{
    if (followTimer > 0)
        followTimer--;
    
    var targetDist = 9999;
    var caveDist = 9999;
    var target = instance_nearest(x, y, o44_Player);
    
    if (target)
    {
        if (target.state == -1)
            target = -4;
        else
            targetDist = distance_to_point(target.x, target.y);
    }
    
    if (instance_exists(activeCave))
        caveDist = distance_to_point(activeCave.x, activeCave.y);
    
    if ((caveDist < 64 && caveDist < targetDist) || followTimer == 0)
        move_towards_point(activeCave.x, activeCave.y, speed);
    else if (target)
        move_towards_point(target.x, target.y, speed);
    else
        move_towards_point(activeCave.x, activeCave.y, speed);
}
else if (flying)
{
    move_towards_point(activeCave.x, activeCave.y, speed);
}
else if (_alignedWithTile && _wholeStep)
{
    switch (direction)
    {
        case 0:
            if (!instance_place(x + checkDist, y, o44_Path))
            {
                if (instance_place(x, y - checkDist, o44_Path))
                    direction = 90;
                else if (instance_place(x, y + checkDist, o44_Path))
                    direction = 270;
            }
            
            break;
        
        case 90:
            if (!instance_place(x, y - checkDist, o44_Path))
            {
                if (instance_place(x + checkDist, y, o44_Path))
                    direction = 0;
                else if (instance_place(x - checkDist, y, o44_Path))
                    direction = 180;
            }
            
            break;
        
        case 180:
            if (!instance_place(x - checkDist, y, o44_Path))
            {
                if (instance_place(x, y - checkDist, o44_Path))
                    direction = 90;
                else if (instance_place(x, y + checkDist, o44_Path))
                    direction = 270;
            }
            
            break;
        
        case 270:
            if (!instance_place(x, y + checkDist, o44_Path))
            {
                if (instance_place(x + checkDist, y, o44_Path))
                    direction = 0;
                else if (instance_place(x - checkDist, y, o44_Path))
                    direction = 180;
            }
            
            break;
    }
}

if (hp < 1)
{
    if (value < 10)
        scrSfx(o44__Game.soundExplode[scrIRandomRange(0, 5)], 60);
    else
        scrSfx(sfx_explosion06, 61);
    
    if (scrOnScreenEx(0))
        instance_create(x, y, oFX_ExplosionSmall);
    
    for (var i = 0; i < value; i++)
    {
        var ob = instance_create(x, y, o44_Resource);
        ob.direction = scrIRandomRange(0, 23) * 15;
        ob.speed = scrIRandomRange(5, 10) * 0.1;
        o44__Game.meat++;
    }
    
    o44__Game.meat = min(o44__Game.meat, 99);
    instance_destroy();
}

depth = (camera_get_view_y(view_get_camera(0)) + 216) - y - 8;

if (direction > 90 && direction < 270)
    image_xscale = -1;
else
    image_xscale = 1;
