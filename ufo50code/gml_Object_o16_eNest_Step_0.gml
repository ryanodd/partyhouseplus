if (t++ == 135)
{
    t = 0;
    var _xview = camera_get_view_x(view_get_camera(0));
    
    if ((x + 8) > _xview && (x + 8) < (_xview + 384))
    {
        var _yview = camera_get_view_y(view_get_camera(0));
        
        if ((y + 8) > _yview && (y + 8) < (_yview + 216))
        {
            var n = instance_create(x, y, o16_eNestie);
            n.ydir = dir;
        }
    }
}
