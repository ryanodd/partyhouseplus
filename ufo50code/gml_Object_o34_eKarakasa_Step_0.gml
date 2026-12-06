event_inherited();

if (state == -1)
{
    if (t++ == 30)
    {
        t = 0;
        state++;
    }
}

if (state == 0)
{
    if (t++ >= floor(10 / loopP) && global.halfTime == 0)
    {
        t = 0;
        image_index = 1;
        ySpeed = -2.8;
        var p = scr34_playerfind(x, y);
        
        if (p != -1)
        {
            if (p.x < (x + 8))
                fdir = -1;
            else
                fdir = 1;
        }
        
        state++;
    }
}
else if (state == 1)
{
    x += (fdir * (2/3));
    
    if (ySpeed < 3)
        ySpeed += 0.1;
    else
        ySpeed = 3;
    
    y += ySpeed;
    var p = scr34_playerfind(x, y);
    
    if (p != -1)
    {
        if (y < p.y && abs((x + 8) - p.x) < 4)
        {
            if (fdir == -1)
                x = floor(x);
            else
                x = ceil(x);
            
            ySpeed = 0;
            image_index = 2;
            state = 2;
            exit;
        }
    }
    
    if (ySpeed > 0)
    {
        var ground = collision_line(x + 8, y + 16, x + 8, y + 16 + ySpeed, oCliff, 0, 0);
        
        if (ground)
        {
            if (fdir == -1)
                x = floor(x);
            else
                x = ceil(x);
            
            ySpeed = 0;
            y = ground.y - 16;
            image_index = 0;
            jumpCount++;
            
            if (jumpCount >= 16)
            {
                instance_create(round(x / 16) * 16, y, o34_BonusCrown);
                instance_destroy();
                exit;
            }
            
            state = 0;
        }
    }
    
    if (y > 240)
        instance_destroy();
}
else if (state == 2)
{
    if (t++ == 10)
    {
        t = 0;
        state++;
    }
}
else if (state == 3)
{
    if (ySpeed < 4)
        ySpeed += 0.25;
    else
        ySpeed = 4;
    
    y += ySpeed;
    
    if (y > 216)
        instance_destroy();
}

if (state == 10)
{
    if (x < ((camera_get_view_x(view_get_camera(0)) + 384) - 32))
    {
        var p = scr34_playerfind(x, y);
        
        if (p != -1)
        {
            if (abs((x + 8) - p.x) < 128)
            {
                scrSfx(sfx_warn00, 50);
                y = 176;
                image_index = 3;
                state++;
            }
        }
    }
}
else if (state == 11)
{
    if (t++ == 60)
    {
        t = 0;
        y = 512;
        state++;
    }
}
else if (state == 12)
{
    if (t++ == 30)
    {
        t = 0;
        y = 176;
        image_index = 1;
        ySpeed = -5;
        fdir = 0;
        state = 1;
    }
}
