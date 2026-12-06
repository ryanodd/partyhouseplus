if (!shotKilled)
    exit;

var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));
var _camset = collision_rectangle(_xview, _yview, _xview + 384, _yview + 216, o24_CamSet, 0, 0);

with (_camset)
    instance_destroy();

with (o24_Mas)
{
    camMode = 51;
    xCamPrev = _xview;
    yCamPrev = _yview;
    xCamMin = 3072;
    xCamMax = 3840;
    tCamSnap = -150;
    scr24_SetVisibility(UnknownEnum.Value_1);
}

enum UnknownEnum
{
    Value_1 = 1
}
