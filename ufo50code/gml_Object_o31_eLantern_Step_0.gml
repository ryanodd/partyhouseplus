if (state == 0)
{
    if (t++ == 180)
    {
        t = 0;
        var _xview = camera_get_view_x(view_get_camera(0));
        var _yview = camera_get_view_y(view_get_camera(0));
        
        if (instance_exists(oPlayer) && x > (_xview + 48) && x < (_xview + 336) && y > _yview && y < (_yview + 216))
            state = 1;
    }
}
else if (state == 1)
{
    if (t++ == 24)
    {
        t = 0;
        var p = scr31_pFind(x, y, 1);
        
        if (p != -1)
        {
            var f = instance_create(x, y, o31_eFirel);
            f.direction = round(point_direction(x, y, p.x, p.y - 8) / 15) * 15;
            f.direction += scrChoose(-30, -15, 0, 15, 30);
            f.speed = 2/3;
        }
        
        state = 0;
    }
}
