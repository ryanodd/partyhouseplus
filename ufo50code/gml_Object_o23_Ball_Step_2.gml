if (!myTurn)
    exit;

if (state == STATE_CAMERA_MANUAL)
    exit;

var _camCenter = floor(camX + 192);
var _camThreshold = 0;
var _camSpeedMax = 24;

if (state == STATE_SHOT_AIM)
    _camCenter += camScreenOffset;

if (state != STATE_SHOT_AIM)
{
    _camThreshold = 32;
    _camSpeedMax = SPD_MAX;
}

var threshRight = _camCenter + _camThreshold;
var threshLeft = _camCenter - (_camThreshold * 2);
var _camSpeed = 0;

if ((x - threshRight) > 1)
    _camSpeed = x - threshRight;
else if ((x - threshLeft) < 1)
    _camSpeed = x - threshLeft;

_camSpeed *= 0.1;
_camSpeed = clamp(_camSpeed, -_camSpeedMax, _camSpeedMax);

if (_camSpeed != 0)
{
    camX += _camSpeed;
}
else
{
    if (state == STATE_SHOT_AIM)
        camX = x - camScreenOffset - 192;
    
    camX = floor(camX);
}

camX = clamp(camX, 0, subRoomWidth - 384);
set_xview(floor(camX));
