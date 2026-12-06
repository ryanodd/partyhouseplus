if (t++ >= 40)
    t = 0;

if (abs(ysp) > 0)
{
    y += ysp;
    
    if (abs(ysp) > 0.1)
        ysp *= 0.95;
    else
        ysp = 0;
}

if (instance_exists(oPlayer))
{
    var pp = scr46_ClosestPlayer(x, y);
    
    if (instance_number(oPlayer) == 2)
    {
        var ship1 = instance_find(oPlayer, 0);
        var ship2 = instance_find(oPlayer, 1);
        
        if (!ship1.fire1 && ship2.fire1)
            pp = ship1;
        else if (!ship2.fire1 && ship1.fire1)
            pp = ship2;
    }
    
    direction = point_direction(x, y, pp.x, pp.y);
    
    if (!pp.fire1)
    {
        if (t >= 10)
            t = 0;
        
        image_speed = 1/3;
        
        if (speed < 5)
            speed += 0.25;
        else
            speed = 5;
    }
    else
    {
        image_speed = 0.2;
        
        if (speed > 0.3)
            speed *= 0.9;
        else
            speed = 0.3;
    }
}

if (x < (camera_get_view_x(view_get_camera(0)) - 8))
    instance_destroy();

if (tt++ >= 600)
    instance_destroy();
