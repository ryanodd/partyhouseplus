if (!active)
{
    instance_destroy();
    exit;
}

tFlash++;

if (tFlash == 1)
    iFlash = 4;
else if (tFlash == 3)
    iFlash = 0;
else if (tFlash >= 15)
    tFlash = 0;

if (riser)
{
    if (y < (camera_get_view_y(view_get_camera(0)) - 32))
    {
        speed = 0.7;
        direction = 270;
        image_index = (direction % 90) / 22.5;
        y = camera_get_view_y(view_get_camera(0)) - 16;
        tt = -999;
        riser = false;
        
        if (instance_exists(oPlayer))
            x = (floor(oPlayer.x / 16) * 16) + 8;
        else
            x = camera_get_view_x(view_get_camera(0)) + 8 + (scrIRandomRange(0, 8) * 16);
    }
}

if (!riser && speed > 0.7)
{
    speed *= 0.95;
    speed = max(speed, 0.7);
}

if (t++ >= 15)
{
    t = 0;
    var fx = scrFX(sUFOThruster, 0.2, round(x - lengthdir_x(12, direction)), round(y - lengthdir_y(12, direction)));
    fx.depth = 50;
    
    if (riser)
    {
        if (direction < 90)
        {
            direction += 22.5;
            image_index = (direction % 90) / 22.5;
        }
    }
    
    if (track && instance_exists(oPlayer))
    {
        var aDir = point_direction(x, y, oPlayer.x, oPlayer.y);
        var aDiff = angle_difference(direction, aDir);
        
        if (abs(aDiff) > 22.5)
        {
            direction -= (sign(aDiff) * 22.5);
            image_index = (direction % 90) / 22.5;
        }
    }
}

if (riser)
    exit;

t++;

if (place_meeting(x, y, oBlockPar) || tt >= 300)
{
    if (scrOnScreenEx(64))
        scr38_deathAnim(17, false);
    
    instance_destroy();
}
