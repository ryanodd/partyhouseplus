draw_self();

for (var i = 0; i < 8; i++)
{
    var xd = (x - 8) + lengthdir_x(siz, dir + (i * 45));
    var yd = (y - 8) + lengthdir_y(siz, dir + (i * 45));
    xd = round(xd / 8) * 8;
    yd = round(yd / 8) * 8;
    draw_sprite(s03_Circle, 1, xd, yd);
}
