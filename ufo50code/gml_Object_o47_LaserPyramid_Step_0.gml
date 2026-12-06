event_inherited();

if (!active)
{
    if (spawnSide == 1)
        targetx = 304 + ((y / 160) * 64);
    else
        targetx = 80 - ((y / 160) * 64);
    
    targety = ystart;
    xx += ((targetx - xx) / 20);
    yy += ((targety - yy) / 15);
    
    if (point_distance(xx, yy, targetx, targety) < 8)
        image_speed += 0.01;
    
    if (image_index >= 0.4)
    {
        if (!prep)
        {
            with (o47_Control)
                scrSfx(soundLaserPyramidCharge, 60);
            
            myBeam = instance_create(x, y + 16, o47_LaserBeam);
            prep = true;
        }
    }
    
    if (image_speed >= 0.5)
    {
        image_speed = 0.5;
        image_index = floor(image_index);
        invincible = false;
        active = true;
    }
}
else if (verify(oPlayer))
{
    if (hit)
    {
        hit = false;
        
        if (xx > oPlayer.x)
        {
            if (xsp < 1)
                xsp = 1;
            
            xsp = approach(xsp, 4, 0.5);
        }
        else
        {
            if (xsp > -1)
                xsp = -1;
            
            xsp = approach(xsp, -4, 0.5);
        }
    }
    
    if (xx > oPlayer.x)
    {
        xsp = approach(xsp, -xspmax, 0.1);
        
        if ((xx + xsp) > (room_width - 24))
        {
            xx = room_width - 24;
            xsp = 0;
        }
    }
    else
    {
        xsp = approach(xsp, xspmax, 0.1);
        
        if ((xx + xsp) < 24)
        {
            xx = 24;
            xsp = 0;
        }
    }
}

if (verify(myBeam))
    myBeam.x = x;

if (tTimeout++ >= 900)
    event_user(0);
