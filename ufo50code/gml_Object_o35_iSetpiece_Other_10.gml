if (instance_exists(oTextBox))
{
    used = true;
    exit;
}

var _id = id;

with (o35_Game)
{
    var _k = 0;
    
    for (var i = 0; i < (interactSelect + 1); i++)
    {
        var _obj = ds_list_find_value(interactList, i);
        
        if (_obj == other.id)
        {
            if (i > 0 && _obj == ds_list_find_value(interactList, i - 1))
                _k++;
        }
    }
    
    var _exout = scrStringFormat(scrString("setpiece_examine_without"), _id.roomName);
    var _exin = scrString("setpiece_examine_within");
    var _search = scrString("setpiece_search");
    var _n = scrString("setpiece_exit_n");
    var _s = scrString("setpiece_exit_s");
    var _e = scrString("setpiece_exit_e");
    var _w = scrString("setpiece_exit_w");
    
    switch (_id.interactName[_k])
    {
        case _exout:
            scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, _id.roomLook[0]);
            break;
        
        case _exin:
            var _str = scrStringFormatExt(_id.roomLook[2], 26, 3);
            var _h = scrDrawTextBoxGetHeight(_str, 32, 26, 3);
            scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, 216 - _h, 248, -1, -10, _id.roomLook[2]);
            gameState = UnknownEnum.Value_0;
            _id.canExamine = false;
            break;
        
        case _search:
            gameState = UnknownEnum.Value_0;
            
            with (_id)
                event_user(3);
            
            break;
        
        case _w:
            var _xx = _id.ox;
            var __id = _id;
            
            with (o35_iSetpiece)
            {
                if (setpieceID == _id.setpieceID && (ox <= _xx || (o35_Game.currentFloor == 6 && !scr35_TileCheckSolid(o35_Game.map[ox - 1][oy]))) && (!scr35_TileCheckSolid(o35_Game.map[ox - 1][oy]) || o35_Game.map[ox - 1][oy] == "8"))
                {
                    __id = id;
                    _xx = __id.ox;
                }
            }
            
            with (_id)
            {
                exitFrom = __id;
                exitAngle = 180;
                event_user(4);
            }
            
            break;
        
        case _e:
            var _xx = _id.ox;
            var __id = _id;
            
            with (o35_iSetpiece)
            {
                if (setpieceID == _id.setpieceID && ox >= _xx && (!scr35_TileCheckSolid(o35_Game.map[ox + 1][oy]) || o35_Game.map[ox + 1][oy] == "8"))
                {
                    __id = id;
                    _xx = __id.ox;
                }
            }
            
            with (_id)
            {
                exitFrom = __id;
                exitAngle = 0;
                event_user(4);
            }
            
            break;
        
        case _n:
            var _yy = _id.oy;
            var __id = _id;
            
            with (o35_iSetpiece)
            {
                if (setpieceID == _id.setpieceID && oy <= _yy && (!scr35_TileCheckSolid(o35_Game.map[ox][oy - 1]) || o35_Game.map[ox][oy - 1] == "8"))
                {
                    __id = id;
                    _yy = __id.oy;
                }
            }
            
            with (_id)
            {
                exitFrom = __id;
                exitAngle = 90;
                event_user(4);
            }
            
            break;
        
        case _s:
            var _yy = _id.oy;
            var __id = _id;
            
            with (o35_iSetpiece)
            {
                if (setpieceID == _id.setpieceID && oy >= _yy && (!scr35_TileCheckSolid(o35_Game.map[ox][oy + 1]) || o35_Game.map[ox][oy + 1] == "8"))
                {
                    __id = id;
                    _yy = __id.oy;
                }
            }
            
            with (_id)
            {
                exitFrom = __id;
                exitAngle = 270;
                event_user(4);
            }
            
            break;
    }
}

interactName = interactOutside;
used = true;

enum UnknownEnum
{
    Value_0
}
