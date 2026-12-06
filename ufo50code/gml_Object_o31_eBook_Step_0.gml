depth = -(y - camera_get_view_y(view_get_camera(0)));

if (state == 0)
{
    if (spd < 4.5)
        spd += 0.5;
    
    x += lengthdir_x(spd, dir);
    y += lengthdir_y(spd, dir);
    var c = instance_place(x, y, o31_Dir);
    
    if (c)
    {
        if (dir != c.dir)
        {
            if ((dir == 0 && (x - 8) >= c.x) || (dir == 90 && (y - 8) <= c.y) || (dir == 180 && (x - 8) <= c.x) || (dir == 270 && (y - 8) >= c.y))
            {
                x = c.x + 8;
                y = c.y + 8;
                dir = c.dir;
                spd = 0;
                state++;
            }
        }
    }
}
else if (state == 1)
{
    if (t++ == 25)
    {
        t = 0;
        state = 0;
    }
}

if (tImg++ == 3)
{
    tImg = 0;
    
    if (img2++ >= 3)
        img2 = 0;
    
    image_index = img + img2;
}
