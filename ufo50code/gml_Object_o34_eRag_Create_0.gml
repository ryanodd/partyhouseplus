event_inherited();
life = 2;
worth = 50;
xx = x;
yy = y;
xsp = 0;
ysp = -0.2;
ys = 0;
ysin = 90;
ysScale = 0;
var p = scr34_playerfind(x, y);

if (p != -1)
{
    if (p.x < x)
        face = -1;
    else
        face = 1;
}

image_speed = 0.2;
depth -= 1;
