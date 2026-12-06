function scr06_SetMovement(arg0, arg1, arg2, arg3)
{
    var _type = arg0;
    var _relative = arg3;
    
    if (_type == UnknownEnum.Value_0)
    {
        var _xVel = arg1;
        var _yVel = arg2;
        
        if (_relative)
        {
            ballSpeedHorz = lengthdir_x(ballSpeed, ballDir) + _xVel;
            ballSpeedVert = lengthdir_y(ballSpeed, ballDir) + _yVel;
        }
        else
        {
            ballSpeedHorz = _xVel;
            ballSpeedVert = _yVel;
        }
        
        ballSpeed = point_distance(0, 0, ballSpeedHorz, ballSpeedVert);
        
        if (ballSpeed > 0)
            ballDir = point_direction(0, 0, ballSpeedHorz, ballSpeedVert);
        
        exit;
    }
    
    if (_type == UnknownEnum.Value_1)
    {
        var _vel = arg1;
        var _dir = arg2;
        
        if (_relative)
        {
            ballSpeed = max(0, point_distance(0, 0, ballSpeedHorz, ballSpeedVert) + _vel);
            ballDir = point_direction(0, 0, ballSpeedHorz, ballSpeedVert) + _dir;
        }
        else
        {
            ballSpeed = _vel;
            ballDir = _dir;
        }
        
        ballSpeedHorz = lengthdir_x(ballSpeed, ballDir);
        ballSpeedVert = lengthdir_y(ballSpeed, ballDir);
        exit;
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1
}
