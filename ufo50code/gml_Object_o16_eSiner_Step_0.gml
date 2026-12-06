if (!init)
    exit;

var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));

if (state == 0)
{
    if (yy >= (_yview + 64))
    {
        if ((face == 1 && (_xview - 16) >= x) || (face == -1 && (_xview + 384) >= x))
        {
            y = yy;
            state = 1;
        }
    }
}
else if (state == 1)
{
    sine = scrWrap(sine + 2, 360);
    ysp = dsin(sine) * 1.08;
    yy += ysp;
    xx += ((face * 2) / 3);
    x = round(xx);
    y = round(yy);
    
    if (abs(ysp) < 0.75)
        image_index = 0;
    else if (sign(ysp) == 1)
        image_index = 1;
    else
        image_index = 2;
    
    if (tFx++ >= 8)
    {
        tFx = 0;
        var fx = scrFX(s16_FxDust, 1/3, (x + 8) - (12 * face), y + 8);
        fx.depth = 10;
    }
    
    if ((face == -1 && (x + 8) < _xview) || (face == 1 && (x + 8) > (_xview + 384)))
    {
        instance_destroy();
        exit;
    }
}
