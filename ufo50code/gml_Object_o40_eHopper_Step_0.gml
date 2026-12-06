t++;

if (state == 0)
{
    if (t >= 90)
    {
        t = 0;
        scrSfx(sfx_jump00, 50, false, false);
        ySpeed = -3;
        image_index = 1;
        state = 1;
    }
}
else if (state == 1)
{
    if (!instance_place(x + face, y, oBlockPar))
        x += face;
    else
        face = -face;
    
    if (x < (camera_get_view_x(view_get_camera(0)) + 64 + 8))
    {
        x = camera_get_view_x(view_get_camera(0)) + 64 + 8;
        face = -face;
    }
    else if (x > ((camera_get_view_x(view_get_camera(0)) + 384) - 64 - 8))
    {
        x = (camera_get_view_x(view_get_camera(0)) + 384) - 64 - 8;
        face = -face;
    }
    
    ySpeed += 0.1;
    ground = instance_place(x, ceil(y + ySpeed) + 3, oBlockPar);
    cliff = instance_place(x, ceil(y + ySpeed) + 3, oCliff);
    
    if (!ground && !(ySpeed > 0 && cliff))
    {
        y += ySpeed;
    }
    else
    {
        if (ground)
            y = ground.y - 8;
        else
            y = cliff.y - 8;
        
        ySpeed = 0;
        image_index = 0;
        
        if (scrIRandomRange(0, 3) == 0)
            face = -face;
        
        state = 0;
    }
}
