if (scr06_EnemyHandleCutscene())
    exit;

if (ballSpeed <= 0.1 || !isMoving)
{
    var _resetPos = scr06_EnemyOutOfView();
    
    if (_resetPos == 2)
    {
        event_user(1);
        exit;
    }
    
    if (_resetPos == 1)
        exit;
    
    aliveTime++;
    isMoving = false;
    
    if (aliveTime > 90)
    {
        with (myBody)
            sprite_index = s06_LadyBugWalk;
        
        ballSpeed = approach(ballSpeed, 0.5, 0.1);
        playerCollide = true;
        var _xcheck = x + lengthdir_x(8, ballDir);
        var _ycheck = y + lengthdir_y(8, ballDir);
        
        if (place_meeting(_xcheck, _ycheck, o06__Wall) || place_meeting(_xcheck, _ycheck, o06__Slope) || place_meeting(_xcheck, _ycheck, o06_Water) || place_meeting(_xcheck, _ycheck, o06_Pit) || place_meeting(_xcheck, _ycheck, o06_FragileGround) || place_meeting(_xcheck, _ycheck, o06_Bush) || place_meeting(_xcheck, _ycheck, o06_WallShort) || (heightLevel == 0 && place_meeting(_xcheck, _ycheck, o06_WallLow)) || (heightLevel == 1 && place_meeting(_xcheck, _ycheck, o06_WallHigh)))
            ballDir += (turnDir * 20);
        else
            ballDir = round(ballDir / 45) * 45;
        
        aimDir = ballDir;
        
        if (aliveTime >= 360)
        {
            aliveTime = 0;
            turnDir = -turnDir;
        }
    }
    else if (aliveTime == 80)
    {
        ballDir = ((ballDir + (45 * turnDir)) div 45) * 45;
    }
    
    scr06_SetMovement(UnknownEnum.Value_1, ballSpeed, ballDir, false);
}
else
{
    isMoving = true;
    aimDir += (ballSpeed * 20);
    
    with (myBody)
        sprite_index = s06_LadyBugBall;
}

if (ballSpeed > 0 && z == 0)
    scr06_SetMovement(UnknownEnum.Value_1, max(ballSpeed - fric, 0), ballDir, false);

scr06_HandleMovement();
scr06_HandleMovementZ();

enum UnknownEnum
{
    Value_1 = 1
}
