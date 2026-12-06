if (state == 0)
{
    if (!place_meeting(x + xsp, y, oBlockPar))
        x += xsp;
    
    if (ysp < 3)
        ysp += 0.1;
    else
        ysp = 3;
    
    var block = instance_place(x, y + ysp, oBlockPar);
    
    if (!block)
    {
        y += ysp;
    }
    else if (ysp > 0)
    {
        if (ysp > 1)
        {
            ysp *= -0.5;
        }
        else
        {
            y = block.y - 16;
            state++;
        }
    }
}
else if (state == 1)
{
    t++;
    
    if (t == 90)
    {
        scrSfx(sfx_warn05, 35);
        image_speed = 1/3;
    }
    
    if (t >= 150)
    {
        var e = instance_create(round(x), round(y), dad);
        
        if (instance_exists(e))
        {
            e.face = -face;
            e.state = awakenState;
            e.image_index = awakenImg;
            e.active = true;
        }
        
        instance_destroy();
    }
}
else if (state == 5)
{
    ysp += 0.1;
    x += xsp;
    y += ysp;
    
    if (t++ >= 60)
        instance_destroy();
}

if (y > (camera_get_view_y(view_get_camera(0)) + 216))
    instance_destroy();
