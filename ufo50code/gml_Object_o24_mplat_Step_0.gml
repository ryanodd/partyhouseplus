if (!active)
    exit;

if (state != 0)
    exit;

var xm = lengthdir_x(1, dir);
var ym = lengthdir_y(1, dir);
var p = instance_place(x, y - 1, o24_Player);

with (p)
{
    if ((state == 0 || state == 3) || (state == 2 && ySpeed > 0))
    {
        xx += xm;
        yy += ym;
        x += xm;
        y += ym;
    }
}

x += xm;
y += ym;

if ((++t % 16) == 0)
{
    if (step++ >= (range - 1))
    {
        step = 0;
        dir += 180;
        dir = scrWrap(dir, 360);
    }
}
