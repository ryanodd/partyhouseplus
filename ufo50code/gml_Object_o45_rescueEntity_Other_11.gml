var RESCUE = o45_rescueController;
var _canseex = true;
var _canseey = true;

if (type == UnknownEnum.Value_6)
{
    with (o45_rescueEntity)
    {
        if (id != other.id && type != UnknownEnum.Value_2 && type != UnknownEnum.Value_0 && type != UnknownEnum.Value_1)
        {
            if (x == other.x && ds_grid_get_min(RESCUE.MAP, x, y, other.x, other.y) > -1)
                _canseey = false;
            
            if (y == other.y && ds_grid_get_min(RESCUE.MAP, x, y, other.x, other.y) > -1)
                _canseex = false;
        }
    }
}

with (o45_rescueEntity)
{
    if (type == UnknownEnum.Value_2 && detectable)
    {
        if (y == other.y && _canseex)
        {
            var _seex = sign(x - other.x);
            var _x = other.x;
            var _seen = true;
            
            repeat (RESCUE.MAP_WIDTH)
            {
                if (_x == x)
                {
                    break;
                }
                else if (ds_grid_get(RESCUE.MAP, _x + _seex, y) > -1)
                {
                    _x += _seex;
                }
                else
                {
                    _seen = false;
                    break;
                }
            }
            
            if (_seen)
            {
                if (!other.spotted_player)
                {
                    with (o45__Game)
                        scrSfx(soundEnemyAlerted, 40, false, false);
                    
                    other.spotted_player = true;
                }
                
                other.left = x < other.x;
                other.right = x > other.x;
                other.up = false;
                other.down = false;
                other.act = true;
            }
        }
        else if (x == other.x && _canseey)
        {
            var _seey = sign(y - other.y);
            var _y = other.y;
            var _seen = true;
            
            repeat (RESCUE.MAP_WIDTH)
            {
                if (_y == y)
                {
                    break;
                }
                else if (ds_grid_get(RESCUE.MAP, x, _y + _seey) > -1)
                {
                    _y += _seey;
                }
                else
                {
                    _seen = false;
                    break;
                }
            }
            
            if (_seen)
            {
                if (!other.spotted_player)
                {
                    with (o45__Game)
                        scrSfx(soundEnemyAlerted, 40, false, false);
                    
                    other.spotted_player = true;
                }
                
                other.up = y < other.y;
                other.down = y > other.y;
                other.left = false;
                other.right = false;
                other.act = true;
            }
        }
        else if (abs(x - other.x) <= 1 && abs(y - other.y) <= 1)
        {
            if (!other.spotted_player)
            {
                with (o45__Game)
                    scrSfx(soundEnemyAlerted, 40, false, false);
                
                other.spotted_player = true;
            }
            
            other.up = y < other.y && ds_grid_get(RESCUE.MAP, other.x, other.y - 1) > -1 && (scrChoose(true, false) || other.up);
            other.down = y > other.y && ds_grid_get(RESCUE.MAP, other.x, other.y + 1) > -1 && (scrChoose(true, false) || other.down);
            other.left = x < other.x && ds_grid_get(RESCUE.MAP, other.x - 1, other.y) > -1 && !other.up && !other.down;
            other.right = x > other.x && ds_grid_get(RESCUE.MAP, other.x + 1, other.y) > -1 && !other.up && !other.down;
        }
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_6 = 6
}
