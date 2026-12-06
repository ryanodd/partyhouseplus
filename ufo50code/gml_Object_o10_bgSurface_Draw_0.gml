var _yview = camera_get_view_y(view_get_camera(0));

if (_yview > (y + 16))
    exit;

var _xview = camera_get_view_x(view_get_camera(0));

for (var i = 0; i < image_xscale; i++)
{
    var _x = x + (16 * i);
    
    if (_x < (_xview & -16))
        continue;
    
    if (_x > (_xview + 384))
        exit;
    
    draw_sprite(sprite_index, image_index, x + (i * 16), y);
}
