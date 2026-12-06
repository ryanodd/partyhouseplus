if (state == 0)
{
    if (vspeed < 4)
        vspeed += 0.5;
    
    distX = abs(x - targetX);
    
    if (distX < 8)
        hspeed = approach(hspeed, 0, 0.5);
    else if (distX < 16)
        hspeed = approach(hspeed, 0, 0.25);
    else if (distX < 32)
        hspeed = approach(hspeed, 0, 0.2);
    else if (distX < 64)
        hspeed = approach(hspeed, 0, 0.1);
    else
        hspeed = approach(hspeed, 0, 0.01);
    
    if (vspeed > 0 && y > targetY)
    {
        y = targetY;
        state = 1;
        speed = 0;
        moveCount = 120;
        image_speed = 0.1;
    }
}
