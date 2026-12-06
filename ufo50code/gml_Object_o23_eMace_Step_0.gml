if (!active)
    exit;

if (!init)
{
    x = floor((xx + lengthdir_x(32, dir)) - 8);
    y = floor((yy + lengthdir_y(32, dir)) - 8);
    var _oMace = instance_create(x, y, object_index);
    _oMace.dir = scrWrap(dir + 180, 360);
    _oMace.xx = xx;
    _oMace.yy = yy;
    _oMace.x = floor((xx + -32) - 8);
    _oMace.y = floor((yy + 0) - 8);
    _oMace.active = true;
    _oMace.init = true;
    init = true;
    exit;
}

dir = scrWrap(dir + 2, 360);
x = floor((xx + lengthdir_x(32, dir)) - 8);
y = floor((yy + lengthdir_y(32, dir)) - 8);
