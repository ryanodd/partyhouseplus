if (state == STATE_INACTIVE)
{
    visible = false;
    speed = 0;
    spin = 0;
    z = 0;
    zVel = 0;
    force = 0;
    flameCount = 0;
    stopped = 0;
    x = o22_Ref.x;
    xprevious = x;
    y = o22_Ref.y;
    yprevious = y;
    speed = 0;
    combo = 0;
    direction = 90;
    visible = false;
    invisCount = 0;
    wallTimer = 0;
}
else if (state == STATE_ACTIVE)
{
    visible = true;
    
    if (stopped)
        exit;
    
    if (invisCount > 0)
        invisCount--;
    
    if (flameCount > 0)
    {
        flameCount--;
        
        if (flameCount == 0)
            force = 0;
    }
    
    if (spin != 0 && alarm[1] == -1 && alarm[2] == -1)
    {
        if (spinActive)
        {
            direction += spin;
            x += (hitDir * clamp(speed * 0.1 * spin, 4, 8));
        }
    }
    
    fric = 0.01 * global.g22_speed;
    
    if (speed >= 1 && flameCount == 0)
        speed = max(speed - fric, 1);
    else if (x < camera_get_view_x(view_get_camera(0)) || x > (camera_get_view_x(view_get_camera(0)) + 384))
        speed = max(speed - fric, 1);
    else if (speed < 1)
        speed = max(speed - fric, 0.1 * (place_meeting(x, y, o22_PlayerL) || place_meeting(x, y, o22_PlayerR)), 0);
    
    if (speed == 0)
        direction = round(direction / 180) * 180;
    
    if (hspeed == 0)
    {
        if (x < camera_get_view_x(view_get_camera(0)))
            hspeed = -0.01;
        else if (x > (camera_get_view_x(view_get_camera(0)) + 384))
            hspeed = 0.01;
    }
    
    Z_GRAVITY = 0.3 * global.g22_speed;
    
    if (z > 0 && zVel > (-zAcc * 10))
        zVel -= zAcc;
    
    z = max(z + zVel, 0);
    
    if (z <= 0)
    {
        spinActive = true;
        z = 0;
        zAcc = approach(zAcc, Z_GRAVITY, 0.5);
        
        if (zVel < 0)
            zVel = -zVel * 0.5;
        
        if (abs(zVel) <= 0.5)
            zVel = 0;
    }
}
