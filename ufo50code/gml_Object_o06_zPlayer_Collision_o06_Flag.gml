if (!global.textboxExists && flagSkipCount == 0)
{
    scrSfx(sfx_special12, 80);
    scr06_SetMovement(UnknownEnum.Value_1, 0.5, point_direction(other.x, other.y, x, y), false);
    zVel = 1;
    o06__Game.safeZone = true;
    o06__Game.flagX = other.x;
    o06__Game.flagY = other.y;
    other.activeTime = 0;
    var _angle = scrRandom(360);
    
    repeat (3)
    {
        var fx = instance_create(other.x, other.y - 12, oFX_StarRotate);
        fx.direction = _angle;
        fx.speed = 2;
        fx.depth = -5;
        _angle += 135;
    }
    
    var _tboxy = global.g06_ty;
    var _cam = view_get_camera(0);
    
    if (other.y < (camera_get_view_y(_cam) + 108))
        _tboxy += 136;
    
    if (o06__Game.startGame)
    {
        var _tbox = scrDrawTextBoxString(global.g06_tx, _tboxy, global.g06_tw, global.g06_th, -1000, "game_continue");
        _tbox.alignCenter = true;
        o06__Game.startGame = false;
        
        if (_tbox.str[1] == "" && _tbox.str[2] == "")
        {
            _tbox.str[1] = _tbox.str[0];
            _tbox.str[0] = "";
        }
    }
    else
    {
        var _tbox = scrDrawTextBoxString(global.g06_tx, _tboxy, global.g06_tw, global.g06_th, -1000, "game_save");
        _tbox.alignCenter = true;
        o06__Game.golfStrokes = o06__Game.golfStrokesMax;
        o06__Game.savePosition = true;
        scrSaveGame(0);
        
        if (_tbox.str[1] == "" && _tbox.str[2] == "")
        {
            _tbox.str[1] = _tbox.str[0];
            _tbox.str[0] = "";
        }
    }
    
    with (o06__BogeyParent)
    {
        x = xstart;
        y = ystart;
        ballSpeed = 0;
        ballSpeedHorz = 0;
        ballSpeedVert = 0;
        zVel = 0;
        event_user(1);
    }
    
    flagSkipCount = 30;
}

enum UnknownEnum
{
    Value_1 = 1
}
