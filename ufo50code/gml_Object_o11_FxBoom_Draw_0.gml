var ii;

if ((t % 2) == 0)
    ii = 0;
else
    ii = 1;

for (var i = ii; i < 6; i += 2)
{
    var xd = round(x + lengthdir_x(siz, 60 * i));
    var yd = round((y - 8) + lengthdir_y(siz, 60 * i));
    draw_sprite(s11_FxExpl, floor(t / 5), xd, yd);
}

for (var i = 0; i < 3; i++)
{
    var xd = round(x + lengthdir_x(siz * 2, 45 + (120 * i)));
    var yd = round(y + lengthdir_y(siz * 2, 45 + (120 * i)));
    draw_sprite(s11_FxStar, (t % 20) * 0.2, xd, yd);
}
