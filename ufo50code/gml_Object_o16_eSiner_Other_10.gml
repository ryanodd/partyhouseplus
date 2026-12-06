var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));

if (face == 1)
{
    sine = 90;
    xOff = 0;
}
else
{
    sine = 270;
    xOff = 16;
}

if (!spawner)
{
    y = -1000;
    
    if (x == _xview)
        x -= 16;
    else if (x == (_xview + 368))
        x += 16;
    
    xx = x;
    
    if ((face == 1 && x < (_xview - 16)) || (face == -1 && x < (_xview + 384)) || y > _yview)
    {
        instance_destroy();
        exit;
    }
}
else
{
    state = 1;
}

init = true;
