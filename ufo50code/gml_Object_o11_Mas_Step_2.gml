var _xCamSet = camera_get_view_x(view_get_camera(0));
var _yCamSet = camera_get_view_y(view_get_camera(0));

if (verify(oPlayer))
{
    var pcount = instance_number(oPlayer);
    var pNum1 = instance_find(oPlayer, 0);
    var pNum2 = instance_find(oPlayer, 1);
    
    if (camMode == CAMERA_MODE_HORI_FREE)
    {
        if (pcount == 1)
        {
            _xCamSet = oPlayer.x - 192;
        }
        else
        {
            var xpmin = min(pNum1.x, pNum2.x);
            var xpmax = max(pNum1.x, pNum2.x);
            var xCamTest1 = xpmin - 8;
            var xCamTest2 = xpmax - 192;
            
            if (_xCamSet < xCamTest1 && _xCamSet < xCamTest2)
                _xCamSet = min(xCamTest1, xCamTest2);
            
            _xCamSet = min(_xCamSet, xCamTest2 + 32);
        }
    }
    else if (camMode == CAMERA_MODE_VERT_FREE || camMode == CAMERA_MODE_VERT_UP || camMode == CAMERA_MODE_VERT_DOWN)
    {
        var ypmin, ypmax;
        
        if (pcount == 1)
        {
            ypmin = oPlayer.y;
            ypmax = oPlayer.y;
        }
        else
        {
            ypmin = min(pNum1.y, pNum2.y);
            ypmax = max(pNum1.y, pNum2.y);
        }
        
        if (camMode == CAMERA_MODE_VERT_FREE)
        {
            _yCamSet = ypmin - 120;
        }
        else if (camMode == CAMERA_MODE_VERT_UP)
        {
            var yCamTest = (ypmin - 108) + 8;
            
            if (yCamTest < yCamGrid)
                yCamGrid = scrQuantize(yCamTest, 8, 1);
            
            if (yCamGrid < _yCamSet)
                _yCamSet = min(_yCamSet - 1, yCamTest);
        }
        else if (camMode == CAMERA_MODE_VERT_DOWN)
        {
            _yCamSet = max(_yCamSet, ypmax - 112);
        }
    }
    
    if (tCamLerp != -1)
    {
        var _lerpFactor = 1 - (tCamLerp / tCamLerpMax);
        _xCamSet = lerp(xCamLerp, _xCamSet, _lerpFactor);
        _xCamSet = round(_xCamSet);
        _yCamSet = lerp(yCamLerp, _yCamSet, _lerpFactor);
        _yCamSet = round(_yCamSet);
    }
    
    _xCamSet = clamp(_xCamSet, xCamMin, xCamMax);
    _yCamSet = clamp(_yCamSet, yCamMin, yCamMax);
    set_view(_xCamSet, _yCamSet + yShake);
}

if (camMode == CAMERA_MODE_VERT_DOWN)
{
    with (oPlayer)
    {
        var _yMax = camera_get_view_y(view_get_camera(0)) + 8;
        
        if (y <= _yMax)
        {
            y = _yMax;
            yy = _yMax;
        }
    }
}

var _demon = collision_rectangle(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), camera_get_view_x(view_get_camera(0)) + 384, camera_get_view_y(view_get_camera(0)) + 216, o11_eDemon, 0, 0);

with (_demon)
{
    if (active && mode == 1)
        x = (camera_get_view_x(view_get_camera(0)) + 384) - 48;
}
