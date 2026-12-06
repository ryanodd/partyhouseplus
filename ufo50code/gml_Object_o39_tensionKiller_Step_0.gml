if (state == -1)
{
    hspeed = -1;
    
    if (x <= (camera_get_view_x(view_get_camera(0)) + 192))
        state = 0;
}
else if (state == 0)
{
    speed = 0;
    
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        state = rand(1, 2);
        miscCount = rand(60, 320);
    }
}
else if (state == 1)
{
    hspeed = -0.2;
    
    if (x < (camera_get_view_x(view_get_camera(0)) + 64))
        miscCount = 0;
    
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        state = 0;
        miscCount = rand(60, 320);
    }
}
else if (state == 2)
{
    hspeed = 0.2;
    
    if (x > ((camera_get_view_x(view_get_camera(0)) + 384) - 64))
        miscCount = 0;
    
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        state = 0;
        miscCount = rand(60, 320);
    }
}
else if (state == 3)
{
    image_index = 1;
    speed = 0;
}
else if (state == 4)
{
    image_xscale = -1;
    hspeed = 1;
    
    if (x > (camera_get_view_x(view_get_camera(0)) + 384 + 128))
        instance_destroy();
}
