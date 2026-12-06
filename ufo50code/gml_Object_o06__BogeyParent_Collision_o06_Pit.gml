if (global.g06_game_state == UnknownEnum.Value_100)
    exit;

if (state == UnknownEnum.Value_0 && z == 0 && (heightLevel == 0 || !place_meeting(x, y, o06_Bridge)))
{
    var _xcheck = (floor(x / 16) * 16) + 8;
    var _ycheck = (floor(y / 16) * 16) + 8;
    
    if (isMoving)
    {
        var _tempSpeed = lengthdir_x(0.08, point_direction(x, y, other.x + (other.image_xscale * 8), other.y + (other.image_yscale * 8)));
        
        if (((other.x + (other.image_xscale * 8)) < x && ballSpeedHorz < 0) || (other.x > x && ballSpeedHorz > 0))
            scr06_SetMovement(UnknownEnum.Value_0, _tempSpeed, 0, true);
        
        if (((other.y + (other.image_yscale * 8)) < y && ballSpeedVert < 0) || (other.y > y && ballSpeedVert > 0))
            scr06_SetMovement(UnknownEnum.Value_0, 0, _tempSpeed, true);
    }
    
    if (ballSpeed > 2)
    {
        if (!place_meeting(x, y, o06__Slope))
            scr06_SetMovement(UnknownEnum.Value_1, ballSpeed * 0.8, ballDir, false);
    }
    else if (ballSpeed >= 0.1)
    {
        if (!place_meeting(x, y, o06__Slope))
            scr06_SetMovement(UnknownEnum.Value_1, ballSpeed - 0.1, ballDir, false);
        
        if (isMoving && position_meeting(_xcheck, _ycheck, o06_Pit))
        {
            if (abs(ballSpeedHorz) > abs(ballSpeedVert))
                x = approach(x, _xcheck, 1);
            else
                y = approach(y, _ycheck, 1);
        }
    }
    else if (position_meeting(_xcheck, _ycheck, o06_Pit) && scrOnScreenEx(120))
    {
        scrSfx(sfx_drop01, 60);
        ballSpeed = 0;
        state = UnknownEnum.Value_2;
        x = _xcheck;
        y = _ycheck;
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_100 = 100
}
