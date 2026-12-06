function scr23_SetDM()
{
    var _mode = argument[0];
    var _passive = false;
    var _player = -1;
    var _string = "";
    
    if (argument_count > 1)
        _passive = argument[1];
    
    if (argument_count > 2)
        _player = argument[2];
    
    if (argument_count > 3)
        _string = argument[3];
    
    with (o23_DM)
    {
        if (_passive && t != -1)
            return false;
        
        mode = _mode;
        generalTimer = 0;
        blinkMode = true;
        blink = 0;
        
        if (_player != -1)
        {
            player = _player;
            face = global.g23_playerGolfer[_player];
        }
        
        if (_string != "")
            stageName = _string;
        
        switch (_mode)
        {
            case DM_OFF:
                t = -1;
                break;
            
            case DM_CAMERA_NOPE:
                t = 30;
                blinkMode = false;
                break;
            
            case DM_SHOT:
            case DM_PIT:
            case DM_BREAK:
            case DM_BOUNCE:
            case DM_SKIP:
            case DM_BUMPER:
                t = 30;
                break;
            
            case DM_DUNK:
            case DM_GOAL:
            case DM_PAR:
            case DM_UNDER_PAR:
            case DM_HOLE_IN_ONE:
            case DM_CLOSE:
            case DM_PRESS_BUTTON:
            case DM_DROWN:
            case DM_FLAMING:
                t = 60;
                break;
            
            case DM_SAND:
                t = 60;
                ball = true;
                ball_y = -20;
                ball_speed = 6;
                ball_settle = 8;
                break;
            
            case DM_SHOT_CHARGE:
            case DM_PLAYER_READY:
            case DM_WARNING:
            case DM_WRONG_WAY:
            case DM_LETS_GO:
                t = 100;
                break;
            
            case DM_UFO:
            case DM_STAGE_INTRO:
            case DM_META_MESSAGE:
                t = 200;
                break;
            
            default:
                t = 255;
                break;
        }
    }
    
    return true;
}
