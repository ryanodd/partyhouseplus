var _x1 = x - 8;
var _x2 = x + 8;
var _y1 = y - 2;
var _y2 = y + 2;

if (collision_rectangle(_x1 + hspd, _y1, _x2 + hspd, _y2, o09_CollisionBlock, false, false))
    hspd = 0;

if (collision_rectangle(_x1, _y1 + vspd, _x2, _y2 + vspd, o09_CollisionBlock, false, false))
    vspd = 0;

var _wall = -4;

if (hspd != 0)
{
    _wall = instance_place(x + hspd, y, obj_floor);
    
    if (instance_exists(_wall))
    {
        var _canMoveHorz = true;
        
        if (_wall.object_index == o09_WallTop)
            _canMoveHorz = false;
        
        if (_wall.object_index == o09_DoorBlock)
            _canMoveHorz = false;
        
        var _moveRight = true;
        
        if (hspd < 0)
            _moveRight = false;
        
        hspd = 0;
        
        if (_canMoveHorz)
        {
            while (instance_place(x, y, obj_floor))
            {
                if (_moveRight)
                    x -= 1;
                else
                    x += 1;
            }
        }
    }
}

if (vspd != 0)
{
    _wall = instance_place(x, y + vspd, obj_floor);
    
    if (instance_exists(_wall))
    {
        var _y = camera_get_view_y(view_get_camera(0)) + 108;
        var _canMoveUp = true;
        var _canMoveDown = true;
        
        if (_wall.object_index == o09_WallSide)
        {
            _canMoveUp = false;
            _canMoveDown = false;
        }
        else if (_wall.y < _y)
        {
            _canMoveUp = false;
        }
        else if (_wall.y > _y)
        {
            _canMoveDown = false;
        }
        
        if (vspd > 0 && _canMoveUp)
            y = _wall.y - 3;
        else if (_canMoveDown)
            y = _wall.y + 16 + 36;
        
        vspd = 0;
    }
}
