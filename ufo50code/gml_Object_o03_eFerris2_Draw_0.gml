if (!init)
    exit;

for (var i = 0; i < wCount; i++)
{
    var _dotx = round(xx + lengthdir_x(wid, (dir + (spacing * i)) - (spacing * 0.5)));
    var _doty = round(yy + lengthdir_y(wid, (dir + (spacing * i)) - (spacing * 0.5)));
    draw_sprite(s03_FerrisDot, 0, _dotx, _doty);
}

draw_self();
