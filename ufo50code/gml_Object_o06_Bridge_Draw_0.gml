var _xv = camera_get_view_x(view_get_camera(0));

if (x > (_xv + 384) || (x + (image_xscale * 16)) < _xv)
    exit;

var _yv = camera_get_view_y(view_get_camera(0));

if (y > (_yv + 216) || (y + (image_yscale * 16)) < _yv)
    exit;

var player_xx = x;
var player_yy = y;

with (o06_zPlayer)
{
    player_xx = x & -16;
    player_yy = y & -16;
}

for (var i = 0; i < (image_xscale * image_yscale); i++)
{
    var _xx = ((i % image_xscale) * 16) + x_grid;
    var _yy = ((i div image_xscale) * 16) + y_grid;
    var _x = player_xx - _xx;
    
    if (_x < 0)
        _x *= -1;
    
    var _y = player_yy - _yy;
    
    if (_y < 0)
        _y *= -1;
    
    var _dist;
    
    if (_x > _y)
        _dist = _x;
    else
        _dist = _y;
    
    if (_dist > (light_range * 48))
        draw_sprite(s06_Darkness, 2, _xx, _yy);
    
    if (_dist > (light_range * 32))
        draw_sprite(s06_Darkness, 3, _xx, _yy);
    else if (_dist > (light_range * 16))
        draw_sprite(s06_Darkness, 4, _xx, _yy);
}
