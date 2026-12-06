depth = -(y - camera_get_view_y(view_get_camera(0)));

if (t++ == 3)
{
    t = 0;
    image_index++;
    
    if (image_index > 2)
        image_index = 1;
    
    step++;
    
    if (step == 14)
        image_index = 0;
    else if (step == 15)
        instance_destroy();
}
