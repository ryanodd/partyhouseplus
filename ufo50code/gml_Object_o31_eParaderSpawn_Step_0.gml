var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));

if (state == 0 && scrOnScreenDefined(_xview, _yview, 32))
{
    if (num == -1)
    {
        instance_destroy();
        exit;
    }
    
    if ((num == 0 && x <= ((_xview + 384) - 112)) || (num == 1 && x <= ((_xview + 384) - 160)) || (num == 2 && x >= (_xview + 144)) || (num == 3 && x >= (_xview + 208)) || (num == 4 && y >= (_yview + 16)) || (num == 5 && y >= (_yview - 16)))
        state = 1;
}
else if (state == 1)
{
    if (t++ >= 39)
    {
        t = 0;
        var p = instance_create(x + 8, y, o31_eParader);
        
        if (step == 0)
        {
            p.leader = true;
            p.sprite_index = s31_eParaderB;
            p.dropRate = 100;
        }
        
        if (step++ == 5)
            instance_destroy();
    }
}
