if (o12__Game.sprite_index != sFadeBlack)
    exit;

var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));

for (var j = 0; j < 7; j++)
{
    for (var i = 0; i < 12; i++)
    {
        if (j == 0)
            draw_sprite(s12_bgDirt, 1 + (n * 2), _xview + (i * 32), _yview + (j * 32));
        else
            draw_sprite(s12_bgDirt, 0 + (n * 2), _xview + (i * 32), _yview + (j * 32));
    }
}
