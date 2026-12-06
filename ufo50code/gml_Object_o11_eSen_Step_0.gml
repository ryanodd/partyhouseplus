if (!active)
    exit;

if (y < camera_get_view_y(view_get_camera(0)))
    exit;

if (passiveStomp)
{
    if (state < 10)
    {
        image_index = 3;
        state = 10;
    }
}

if (state == 0)
{
    if (t++ >= 1)
    {
        t = 0;
        
        if (tImg++ >= 2)
        {
            tImg = 0;
            
            if (image_index == 1)
                image_index = 2;
            else
                image_index = 1;
        }
        
        x += face;
        
        if (((x - 8) % 16) == 0)
        {
            if (scrIRandomRange(0, r) == 0)
            {
                r = 8;
                image_index = 0;
                state = 1;
            }
            else
            {
                r--;
            }
            
            if (place_meeting(x + (face * 5), y, oBlockPar) || !position_meeting(x + (9 * face), y - 1, oBlockPar))
                face *= -1;
        }
    }
}
else if (state == 1)
{
    if (t++ >= 60)
    {
        t = 0;
        
        if (scrOnScreenEx(0))
            instance_create(x, y + 20, o11_Bullet03);
        
        tImg = 0;
        image_index = 1;
        state = 0;
    }
}

if (state == 10)
{
    ysp += 0.1;
    y += ysp;
    var ground = instance_place(x, y, oBlockPar);
    
    if (!ground)
        ground = instance_place(x, y, oCliff);
    
    if (ground)
    {
        y = ground.y - 16;
        image_index = 4;
        ysp = 0;
        tImg = 0;
        t = 0;
        groundType = true;
        state = 20;
    }
}
else if (state == 20)
{
    if (t++ >= 10)
    {
        t = 0;
        image_index = 5;
        var p = scr11_playerfind(x, y + 8);
        
        if (p != -1)
        {
            if (x < p.x)
                face = 1;
            else
                face = -1;
        }
        
        state++;
    }
}
else if (state == 21)
{
    x += face;
    
    if (place_meeting(x + (face * 5), y, oBlockPar))
        face *= -1;
    
    var ground;
    
    if (!falling)
    {
        ground = instance_place(x, y + 1, oBlockPar);
        
        if (!ground)
            ground = collision_line(x - 4, y + 16, x + 4, y + 16, oCliff, 0, 0);
        
        if (!ground)
            falling = true;
    }
    
    if (falling)
    {
        ysp += 0.1;
        ysp = min(ysp, 3);
        y += ysp;
        ground = instance_place(x, y + 1, oBlockPar);
        
        if (!ground)
            ground = instance_place(x, y + 1, oCliff);
        
        if (ground)
        {
            falling = false;
            ysp = 0;
            y = ground.y - 16;
        }
    }
    
    if (ground)
    {
        ysp = 0;
    }
    else if (ground)
    {
        ysp = 0;
        y = ground.y - 16;
    }
    
    if (tImg++ >= 4)
    {
        tImg = 0;
        
        if (image_index == 5)
            image_index = 6;
        else
            image_index = 5;
    }
    
    if (!scrOnScreenEx(0))
        instance_destroy();
}
