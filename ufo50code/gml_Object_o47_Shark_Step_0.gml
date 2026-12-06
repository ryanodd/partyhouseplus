event_inherited();

if (xsp == 0)
{
    xx += ((xgoal - xx) / 20);
}
else
{
    xx += xsp;
    xsp += (-0.05 * spawnSide);
    xsp = clamp(xsp, -xspmax, xspmax);
}

ysp = approach(ysp, yspmax, ugrav);
yy += ysp;
time++;
var _ysin = sin(time / 20) * 10;
x = round(xx);
y = round(yy + _ysin);
