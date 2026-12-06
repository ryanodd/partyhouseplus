if (abs(other.z - z) > 10)
    exit;

if (!other.playerCollide)
    exit;

var _dirFx = scrIRandomRange(0, 11) * 30;
var _xFx = x + lengthdir_x(8, _dirFx);
var _yFx = y + lengthdir_y(8, _dirFx);
var _fx = scrFX(sFX_StarRotate, 0.5, _xFx, _yFx);
_fx.flickerMode = true;
ballDir = point_direction(other.x, other.y, x, y);
ballSpeed = max(1, ballSpeed * 0.8);

with (other.id)
{
    bumpedBy = other.id;
    event_user(0);
}
