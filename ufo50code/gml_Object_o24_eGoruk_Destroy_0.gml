if (!shotKilled)
    exit;

muteBGM();
var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));
var _camset = collision_rectangle(_xview, _yview, _xview + 384, _yview + 216, o24_CamSet, 0, 0);

with (_camset)
    instance_destroy();

for (var i = 0; i < 6; i++)
{
    with (node[i])
    {
        var fx = scrFX(s24_FxSmoke, 1/3, x, y);
        instance_destroy();
    }
}

with (o24_Mas)
{
    var _delay = 210;
    currZone = UnknownEnum.Value_5;
    tBgmStart = _delay + 30;
    camMode = 51;
    xCamPrev = _xview;
    yCamPrev = _yview;
    xCamMin = 8832;
    xCamMax = 11136;
    tCamSnap = -_delay;
    scr24_SetVisibility(UnknownEnum.Value_5);
}

enum UnknownEnum
{
    Value_5 = 5
}
