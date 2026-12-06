event_inherited();
depth = 500;

if (verify(o47_Control))
    enemypoint = o47_Control.POINTS_BOUNCYBALL;

hpdefault = 12;
hp = hpdefault;
basicMovement = false;
var _papi = 0;

if (verify(o47_Control))
    _papi = o47_Control.enemyNum;

image_index = _papi % 4;
glv = 168;
direction = point_direction(x, y, room_width / 2, 160);
speed = 1;
maxspeed = 3;
gravity = 0.04;
image_speed = 0;
px = x;
py = y;
