if (!global.drawLibraryBG)
    exit;

var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));
var _img = global.BG_MAIN_IMG[global.libraryBG];

for (var j = 0; j < 8; j++)
{
    var _y = _yv + (j * 64);
    
    for (var i = 0; i < 12; i++)
    {
        var _x = _xv + (i * 64);
        draw_sprite(sLibraryBG, _img, _x, _y);
    }
}
