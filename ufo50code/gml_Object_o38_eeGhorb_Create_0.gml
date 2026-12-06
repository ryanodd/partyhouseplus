event_inherited();
life = 3;
damageValue = 4;
dAnim = 13;
deletable = true;
var _dir = scrChoose(0, 180);
_dir += (scrIRandomRange(-4, 4) * 10);

if ((_dir % 90) == 0)
    _dir += scrChoose(-10, 10);

xsp = lengthdir_x(1.2, _dir);
ysp = lengthdir_y(1.2, _dir);
image_speed = 0.1;
depth = -30;
