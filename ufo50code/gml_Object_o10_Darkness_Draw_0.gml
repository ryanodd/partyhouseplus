if (!instance_exists(o10_Game))
    exit;

if (!instance_exists(o10_Player))
    exit;

var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));
var _lightSys = o10_Game.lightSys;

if (!_lightSys)
{
    with (obj_floor)
    {
        if (object_index == o10_KelpGrowth)
            continue;
        
        if (x >= (_xview + 384))
            continue;
        
        if ((x + (16 * image_xscale)) <= _xview)
            continue;
        
        if (y >= (_yview + 216))
            continue;
        
        if ((y + (16 * image_yscale)) <= _yview)
            continue;
        
        draw_rectangle_color(x, y, x + sprite_width, y + sprite_height, c_black, c_black, c_black, c_black, 0);
    }
}

var _player_x = o10_Player.x;
var _player_y = o10_Player.y;
var _shadowmap_x = (_player_x - 112) & -16;
var _shadowmap_y = (_player_y - 112) & -16;

if (_xview != old_xview || _yview != old_yview || _player_x != old_player_x || _player_y != old_player_y)
{
    old_xview = _xview;
    old_yview = _yview;
    old_player_x = _player_x;
    old_player_y = _player_y;
    
    for (var i = 0; i < 16; i++)
    {
        for (var j = 0; j < 16; j++)
        {
            var _img = 9 - ((point_distance(_player_x, _player_y, _shadowmap_x + (16 * i) + 8, _shadowmap_y + (16 * j) + 8) - 24 - (_lightSys * 24)) / 8);
            
            if (_img > 7)
                shadowmap[i][j] = -1;
            else
                shadowmap[i][j] = max(0, _img);
        }
    }
}

var c = 0;
draw_rectangle_color(_xview, _yview, _shadowmap_x - 1, _yview + 216, c, c, c, c, false);
draw_rectangle_color(_shadowmap_x + 240, _yview, _xview + 384, _yview + 216, c, c, c, c, false);
draw_rectangle_color(_xview, _yview, _xview + 384, _shadowmap_y - 1, c, c, c, c, false);
draw_rectangle_color(_xview, _shadowmap_y + 240, _xview + 384, _yview + 216, c, c, c, c, false);

for (var i = 0; i < 16; i++)
{
    for (var j = 0; j < 16; j++)
    {
        if (shadowmap[i][j] == -1)
            continue;
        
        draw_sprite(s10_DarkDither, shadowmap[i][j], _shadowmap_x + (i * 16), _shadowmap_y + (j * 16));
    }
}
