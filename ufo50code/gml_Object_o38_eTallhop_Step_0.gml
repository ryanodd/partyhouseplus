event_inherited();

if (!active)
    exit;

if (state == 0)
{
    if (t-- == 0)
    {
        if (x > (camera_get_view_x(view_get_camera(0)) - 8) && x < (camera_get_view_x(view_get_camera(0)) + 384 + 8) && y > camera_get_view_y(view_get_camera(0)) && y < (camera_get_view_y(view_get_camera(0)) + 216 + 64))
        {
            with (o38_Mas)
                scrSfx(soundTallhopJump, 50, false, false);
        }
        
        ysp = -2.83;
        image_index = 1;
        state = 1;
    }
}
else if (state == 1)
{
    ysp += 0.05;
    
    if (ysp > 0)
        image_index = 2;
    
    var jumptest = scrMovGrav(ysp);
    
    if (jumptest == 2)
    {
        ysp = 0;
        t = scrChoose(10, 30, 50);
        image_index = 0;
        state = 0;
    }
}
