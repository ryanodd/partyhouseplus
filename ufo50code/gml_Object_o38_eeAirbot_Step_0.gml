event_inherited();

if (!active)
    exit;

if (instance_exists(oPlayer))
{
    if (oPlayer.x < x)
        face = -1;
    else
        face = 1;
}

if (state > 0)
{
    if (damageBuffer != -1)
    {
        if (damageBuffer++ >= 30)
        {
            damageBuffer = -1;
            damageValue = 2;
        }
    }
}

if (state == 0)
{
    if (t++ >= 12)
    {
        t = 0;
        image_index++;
        
        if (step++ >= 1)
        {
            step = 0;
            life = 3;
            image_speed = 0.1;
            depth = 1;
            state++;
        }
    }
}
else if (state == 1)
{
    if (t++ >= 30)
    {
        t = 0;
        spd = 0;
        
        if (scrIRandomRange(0, 1) == 0)
        {
            if (instance_exists(oPlayer))
            {
                dir = point_direction(x, y, oPlayer.x, oPlayer.y);
                dir = round(dir / 15) * 15;
                dir += scrChoose(-15, 15);
            }
            else
            {
                dir = scrIRandomRange(0, 23) * 15;
            }
            
            acc = 0.05;
            image_speed = 0.2;
        }
        else
        {
            dir = scrIRandomRange(0, 23) * 15;
            acc = 0.01;
        }
        
        if ((dir % 90) == 0)
            dir += scrChoose(-15, 15);
        
        state = 2;
    }
}
else if (state == 2)
{
    t++;
    
    if (t < 60)
    {
        if (spd < 2.5)
            spd += acc;
        
        spd = min(spd, 2.5);
        
        if (place_meeting(x + lengthdir_x(1, dir), y + lengthdir_y(1, dir), oBlockPar))
        {
            spd *= 0.8;
            t += 3;
        }
    }
    else if (spd > 0.1)
    {
        spd *= 0.95;
    }
    else
    {
        spd = 0;
        t = 0;
        image_speed = 0.1;
        state = 1;
    }
    
    scrMovX(lengthdir_x(spd, dir));
    scrMovY(lengthdir_y(spd, dir));
}

if (state > 0)
{
    if (image_index >= 2)
        image_index = 0;
}

if (x < (camera_get_view_x(view_get_camera(0)) - 24) || x > (camera_get_view_x(view_get_camera(0)) + 384 + 24))
    instance_destroy();
