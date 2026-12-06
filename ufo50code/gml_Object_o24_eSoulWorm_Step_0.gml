var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));
sine += 3;
sine = scrWrap(sine, 360);
var smod = dsin(sine) * 0.75;
xx += lengthdir_x(smod, dir + 90);
yy += lengthdir_y(smod, dir + 90);

if (t-- <= 0)
{
    t = scrChoose(30, 120, 240);
    turn = scrRandomRange(-2, 2);
}

dir = scrWrap(dir + turn, 360);
xx += lengthdir_x(spd, dir);
yy += lengthdir_y(spd, dir);

if (x < (_xview + 12) || x > ((_xview + 384) - 12) || y < (_yview + 12) || y > ((_yview + 216) - 12))
{
    if (spd > spdMin)
    {
        spd *= 0.95;
        spd = clamp(spd, spdMin, spdMax);
    }
}
else if (spd < spdMax)
{
    spd += 0.05;
    spd = clamp(spd, spdMin, spdMax);
}

if (xx < (_xview - 8))
    xx = _xview + 384 + 8;
else if (xx > (_xview + 384 + 8))
    xx = _xview - 8;

if (yy < (_yview - 8))
    yy = _yview + 216 + 8;
else if (yy > (_yview + 216 + 8))
    yy = _yview - 8;

x = round(xx);
y = round(yy);

for (var i = 10; i > 0; i--)
{
    xt[i] = xt[i - 1];
    yt[i] = yt[i - 1];
}

xt[0] = x;
yt[0] = y;

for (var i = 0; i < 2; i++)
{
    if (verify(tail[i]))
    {
        tail[i].x = xt[(i + 1) * 4];
        tail[i].y = yt[(i + 1) * 4];
    }
}
