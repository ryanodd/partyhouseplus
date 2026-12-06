depth = -((y + 12) - camera_get_view_y(view_get_camera(0)));

if (t++ == 4)
{
    t = 0;
    x += lengthdir_x(4, dir);
    y += lengthdir_y(4, dir);
    
    if (dir == 0)
    {
        image_index = 4;
        face = 1;
    }
    else if (dir == 90)
    {
        image_index = 2;
        face = 1;
    }
    else if (dir == 180)
    {
        image_index = 4;
        face = -1;
    }
    else
    {
        image_index = 0;
        face = 1;
    }
    
    img += 0.5;
    
    if (img >= 2)
        img -= 2;
    
    image_index += floor(img);
    var d = instance_place(x, y, o31_Dir);
    
    if (d)
    {
        if ((x - 8) == d.x && y == d.y)
            dir = d.dir;
    }
}
