var yropetop = ystart - 64 - 64;
var xline = -(xstart - x);
var yline = -(yropetop - y);
var points = 10;
var xlinediv = xline / points;
var ylinediv = yline / points;

for (var i = 0; i < points; i++)
{
    var _x = floor(xstart + 8 + (xlinediv * i));
    var _y = floor(yropetop + 8 + (ylinediv * i));
    draw_sprite(s23_2x2, 0, _x, _y);
}

draw_self();
