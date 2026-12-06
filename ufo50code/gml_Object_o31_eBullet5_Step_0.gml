var xp = x;
var yp = y;
t++;
xx += lengthdir_x(2, dir);
yy += lengthdir_y(2, dir);

if (!sined)
{
    sine += 8;
    
    if (sine >= 420)
    {
        sine = 420;
        sined = true;
    }
}

var s = sin(degtorad(sine));
xs += lengthdir_x(s, dir + (90 * side));
ys += lengthdir_y(s, dir + (90 * side));
x = round(xx + xs);
y = round(yy + ys);

for (var i = 9; i > 0; i--)
{
    xt[i] = xt[i - 1];
    yt[i] = yt[i - 1];
}

xt[0] = x;
yt[0] = y;
