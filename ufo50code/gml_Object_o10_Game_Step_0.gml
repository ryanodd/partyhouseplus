var _player_is_dead = global.g10_playerIsDead;
var _px = -999;
var _py = -999;

if (instance_exists(o10_Player))
{
    _px = o10_Player.x;
    _py = o10_Player.y;
}

ds_list_clear(proximity_list);
var n = collision_rectangle_list(_px - 96, _py - 96, _px + 96, _py + 96, o10_eUrchin, false, true, proximity_list, false);

for (var i = 0; i < n; i++)
{
    with (ds_list_find_value(proximity_list, i))
    {
        var _dist = point_distance(_px, _py, x, y);
        
        if (state == 0)
        {
            var _sin = lengthdir_x(2, time);
            
            if (_dist < 72 && !_player_is_dead)
            {
                scrSfx(sfx_spike00, 5);
                image_index = 0;
                snap = -sign(_sin) * 2;
                state = 1;
            }
            else
            {
                time++;
                y = ystart + _sin;
            }
        }
        
        if (state == 1)
        {
            if (snap != 0)
            {
                y = round(ystart + snap);
                snap *= -0.8;
                
                if (snap < 0.5 && snap > -0.5)
                {
                    snap = 0;
                    y = ystart;
                }
            }
            
            if (_dist >= 80)
            {
                image_index = 1;
                state = 0;
            }
        }
    }
}
