var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));

if (instance_number(o31_eHopper) > 2)
    exit;

if (!scr31_OnScreen(0, x, y, _xview, _yview))
    exit;

if (t++ >= tS)
{
    t = 0;
    tS = timer + scrIRandomRange(-30, 30);
    var hop = instance_create(x, y, o31_eHopper);
    hop.dropRate = 0;
    hop.dir = 270;
    hop.mSpeed = 1.5;
    hop.ySpeed = -1.5;
    hop.state = 1;
    hop.xAim = _xview + 192;
    hop.image_index = 1;
}
