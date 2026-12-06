event_inherited();

if (!active)
{
    if (y > 8 && y < glv && x > 8 && x < (room_width - 8))
        active = 1;
}
else
{
    if ((y + vspeed) > glv)
    {
        if (scrOnScreenEx(8))
        {
            with (o47_Control)
                scrSfx(soundEnemyBounceSoft[scrChoose(0, 1, 2)], 40);
        }
        
        y = glv;
        vspeed = -3;
    }
    
    if ((y + vspeed) < 8)
    {
        y = 8;
        vspeed *= -0.5;
    }
    
    if ((x + hspeed) < 8)
    {
        x = 8;
        hspeed *= -1;
    }
    
    if ((x + hspeed) > (room_width - 8))
    {
        x = room_width - 8;
        hspeed *= -1;
    }
    
    if (hit)
    {
        hit = false;
        motion_add(point_direction(hitx, hity, x, y), maxspeed);
        
        if (vspeed > -2)
            vspeed = -2;
    }
    
    var _otherBall = instance_place(x, y, o47_BouncyBalls);
    
    if (verify(_otherBall))
    {
        if (scrOnScreenEx(8))
        {
            with (o47_Control)
                scrSfx(soundEnemyBounceSoft[scrChoose(0, 1, 2)], 40);
        }
        
        motion_add(point_direction(_otherBall.x, _otherBall.y, x, y), speed);
    }
    
    speed = clamp(speed, -maxspeed, maxspeed);
}

if (hitstun)
{
    x = px;
    y = py;
}
else
{
    px = x;
    py = y;
}
