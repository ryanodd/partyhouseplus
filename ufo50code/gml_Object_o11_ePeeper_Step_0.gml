if (!active)
    exit;

if (state == 0)
{
    if (t++ >= 150)
    {
        t = 0;
        var p = scr11_playerfind(x, y + 8);
        
        if (p != -1)
        {
            if (point_distance(x, y + 8, p.x, p.y) > 40)
            {
                image_index = 1;
                state++;
            }
        }
    }
}
else if (state == 1)
{
    if (t++ >= 40)
    {
        t = 0;
        var p = scr11_playerfind(x, y + 8);
        
        if (p != -1 && x > (camera_get_view_x(view_get_camera(0)) + 8) && x < ((camera_get_view_x(view_get_camera(0)) + 384) - 8) && y > camera_get_view_y(view_get_camera(0)) && y < ((camera_get_view_y(view_get_camera(0)) + 216) - 16))
        {
            scrSfx(sfx_shot20, 40);
            var dir = round(point_direction(x, y + 8, p.x, p.y) / 15) * 15;
            var bul = instance_create(x, y + 8, o11_Bullet01);
            bul.direction = dir;
            bul.speed = 2/3;
        }
        
        state++;
    }
}
else if (state == 2)
{
    if (t++ >= 30)
    {
        t = 0;
        image_index = 0;
        state = 0;
    }
}
