if (!active)
    exit;

if (state == 0)
{
    var p = scr11_playerfind(x, y + 8);
    
    if (p != -1)
    {
        if (scrOnScreenEx(-16) && abs(p.x - x) < 112)
        {
            scrSfx(sfx_glass01, 39);
            
            if (p.x < x)
                face = -1;
            else
                face = 1;
            
            image_index = 2;
            state++;
        }
    }
}
else if (state == 1)
{
    if (t++ == 20)
    {
        t = 0;
        
        if (jumpType == 0)
        {
            xsp = 0.68;
            ysp = -2.4;
        }
        else
        {
            xsp = 0;
            ysp = -1;
        }
        
        image_index = 3;
        state++;
    }
}
else if (state == 2)
{
    if (y > (camera_get_view_y(view_get_camera(0)) + 224))
    {
        instance_destroy();
        exit;
    }
    
    scrMovX(face * xsp);
    ysp += 0.1;
    var g = scrMovGrav(ysp);
    
    if (g >= 1)
    {
        var xOff = x - ((floor(x / 16) * 16) + 8);
        
        if (xOff != 0)
            x -= clamp(xOff, -2, 2);
        
        xx = x;
        image_index = 1;
        
        if (scrIRandomRange(0, 3) != 0 || jumpType == 1)
        {
            jumpType = 0;
        }
        else
        {
            jumpType = 1;
            t = 50;
        }
        
        state++;
    }
}
else if (state == 3)
{
    if (t++ >= 60)
    {
        t = 0;
        var p = scr11_playerfind(x, y + 8);
        
        if (p != -1)
        {
            if ((p.x + 24) < x)
                face = -1;
            else if ((p.x - 24) > x)
                face = 1;
        }
        else
        {
            face = scrChoose(-1, 1);
        }
        
        image_index = 2;
        state = 1;
    }
}

if (state > 0)
{
    if (!scrOnScreenEx(0))
        instance_destroy();
}
