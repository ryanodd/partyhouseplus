var _xview_left = camera_get_view_x(view_get_camera(0)) + 48;
var _xview_right = _xview_left + 288;

if (x > _xview_right)
    exit;

var _xscale = image_xscale;

if ((x + (_xscale * 16)) < _xview_left)
    exit;

var _yview_top = camera_get_view_y(view_get_camera(0));
var _yview_bottom = _yview_top + 216;

if (y > _yview_bottom)
    exit;

var _yscale = image_yscale;

if ((y + (_yscale * 16)) < _yview_top)
    exit;

var _update_shadowmap = false;
var _x_player_grid, _y_player_grid;

if (instance_exists(o06_zPlayer))
{
    _x_player_grid = o06_zPlayer.x & -16;
    _y_player_grid = o06_zPlayer.y & -16;
    
    if (_x_player_grid != x_reference || _y_player_grid != y_reference)
    {
        x_reference = _x_player_grid;
        y_reference = _y_player_grid;
        _update_shadowmap = true;
    }
}

if (_update_shadowmap)
{
    for (var j = 0; j < _yscale; j++)
    {
        var _yy = y + (j * 16);
        
        for (var i = 0; i < _xscale; i++)
        {
            var _xx = x + (i * 16);
            var _dist = max(abs(_x_player_grid - _xx), abs(_y_player_grid - _yy));
            
            if (_dist > 144)
                shadowmap[i][j] = 1;
            else if (_dist > 96)
                shadowmap[i][j] = 2;
            else if (_dist > 48)
                shadowmap[i][j] = 3;
            else
                shadowmap[i][j] = -1;
        }
    }
}

for (var j = 0; j < _yscale; j++)
{
    var _yy = y + (j * 16);
    
    for (var i = 0; i < _xscale; i++)
    {
        if (shadowmap[i][j] == -1)
            continue;
        
        var _xx = x + (i * 16);
        
        if (_yy < (_yview_top - 16) || _xx > _xview_right)
        {
            i = _xscale;
        }
        else if (_xx < (_xview_left - 16))
        {
        }
        else if (_yy > _yview_bottom)
        {
            i = _xscale;
            j = _yscale;
        }
        else
        {
            draw_sprite(s06_DarknessDither, shadowmap[i][j], _xx, _yy);
        }
    }
}
