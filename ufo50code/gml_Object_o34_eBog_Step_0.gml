event_inherited();

if (state == 0)
{
    if (t++ >= floor(90 / loopP))
    {
        t = 0;
        var gOver = instance_position(x, y, oCliff);
        var gUnder = instance_position(x, y + 64, oCliff);
        
        if (gOver != -4 && gUnder != -4)
        {
            if (scrIRandomRange(0, 1) == 0)
                yLock = y - 32;
            else
                yLock = y + 32;
        }
        else if (gOver != -4)
        {
            yLock = y - 32;
        }
        else if (gUnder != -4)
        {
            yLock = y + 32;
        }
        else
        {
            yLock = y;
        }
        
        if (yLock <= y)
            ySpeed = -3;
        else
            ySpeed = -1.55;
        
        image_index = 1;
        state++;
    }
}
else if (state == 1)
{
    ySpeed += 0.1;
    y += ySpeed;
    
    if (shot == false)
    {
        if (ySpeed >= 0)
        {
            shot = true;
            var p = scr34_playerfind(x, y);
            
            if (p != -1)
            {
                var bullet = instance_create(x + 16, y + 16, o34_eBullet9);
                var bSpeed = abs(p.x - (x + 16)) / 100;
                bSpeed = clamp(bSpeed, 1, 3);
                
                if (p.x > (x + 16))
                {
                    bullet.x += 16;
                    bullet.xSpeed = bSpeed;
                }
                else
                {
                    bullet.x -= 16;
                    bullet.xSpeed = -bSpeed;
                }
                
                if (loopP != 1)
                {
                    bullet = instance_create(x + 16, y + 16, o34_eBullet9);
                    
                    if (p.x > (x + 16))
                    {
                        bullet.x -= 16;
                        bullet.xSpeed = -bSpeed;
                    }
                    else
                    {
                        bullet.x += 16;
                        bullet.xSpeed = bSpeed;
                    }
                }
            }
        }
    }
    
    if (ySpeed > 0)
    {
        if (y >= yLock)
        {
            y = yLock;
            image_index = 0;
            shot = false;
            state = 0;
        }
    }
}

if (x < camera_get_view_x(view_get_camera(0)))
    instance_destroy();
