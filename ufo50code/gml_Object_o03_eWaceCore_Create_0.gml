depth = 90;
xx = x + 16;
yy = y + 16;
wid = 48;
rot = 0;
anim = 4;
rspeed = -0.5;
maceNum = 4;

for (var i = 0; i < maceNum; i++)
{
    t[i] = 0;
    var _x = xx + lengthdir_x(wid, i * 90);
    var _y = yy + lengthdir_y(wid, i * 90);
    unit[i] = instance_create(_x, _y, o03_eWaceUnit);
}
