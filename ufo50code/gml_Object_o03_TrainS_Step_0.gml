if (t < 4)
{
    t++;
}
else
{
    t = 0;
    x += 1;
    
    if (img == 0)
        img = 1;
    else
        img = 0;
    
    image_index = img;
}

if (x > (camera_get_view_x(view_get_camera(0)) + 384))
    x -= 384;
