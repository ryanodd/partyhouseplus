if (global.g06_game_state == UnknownEnum.Value_100 && !global.textboxExists)
{
    ballSpeed = 0;
    exit;
}

if (!in_view)
    exit;

if (heightLevel == 0)
    depth = 500;
else
    depth = 50;

var _x = x;
var _y = y;
var _z = z;
var _aimDir = aimDir;

with (myBody)
{
    x = _x;
    y = _y - 2 - _z;
}

with (myHead)
{
    var _aim8 = round(_aimDir / 45) * 45;
    x = _x + (dcos(_aim8) * 8);
    y = (_y - _z) + (dsin(_aim8) * 6 * -1);
}

with (myButt)
{
    var _aim16 = round(_aimDir / 22.5) * 22.5;
    x = _x - lengthdir_x(8, _aim16 + lengthdir_x(10, (x * 16) + (y * 16)));
    y = _y - _z - lengthdir_y(6, _aim16 + lengthdir_x(10, (x * 16) + (y * 16))) - 2;
}

enum UnknownEnum
{
    Value_100 = 100
}
