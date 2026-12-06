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
    else if (_resetPos == 1)
    {
        exit;
    }
    
    if (isMoving)
    {
        atX = x;
        atY = y;
    }
    
    isMoving = false;
    isRamming = false;
    
    if (returnLerp >= 1)
    {
        ballSpeed = approach(ballSpeed, 0, 0.1);
        playerCollide = true;
        var _dir = round(point_direction(x, y, o06_zPlayer.x, o06_zPlayer.y) / 90) * 90;
        
        if (place_meeting(x + 16, y, o06__Slope))
            _dir = clamp(_dir, 90, 270);
        
        if (place_meeting(x, y + 16, o06__Slope))
            _dir = clamp(_dir, 0, 180);
        
        if (place_meeting(x, y - 16, o06__Slope) && _dir > 0)
            _dir = clamp(_dir, 180, 360);
        
        if (place_meeting(x - 16, y, o06__Slope))
        {
            if (_dir < 180)
                _dir = clamp(_dir, 0, 90);
            else
                _dir = clamp(_dir, 270, 360);
        }
        
        if (!o06_zPlayer.isMoving)
        {
            ballDir -= (angle_difference(ballDir, _dir) / 5);
            aimDir = ballDir;
        }
        else
        {
            ballDir = round(ballDir / 90) * 90;
            
            if (abs(angle_difference(_dir, ballDir)) < 20 && (abs(x - o06_zPlayer.x) <= 10 || abs(y - o06_zPlayer.y) <= 10) && collision_line(x, y, o06_zPlayer.x, o06_zPlayer.y, o06__Slope, 1, 0) == -4 && collision_line(x, y, o06_zPlayer.x, o06_zPlayer.y, o06_Mushroom, 1, 0) == -4 && (abs(x - o06_zPlayer.x) < 128 && abs(y - o06_zPlayer.y) < 96))
            {
                scrSfx(sfx_dash01, 60);
                scr06_SetMovement(UnknownEnum.Value_1, 8, ballDir, false);
                isMoving = true;
                isRamming = true;
                returnLerp = 0;
            }
        }
    }
    else if (!o06_zPlayer.isMoving)
    {
        image_index += 0.1;
        ballDir -= (angle_difference(ballDir, point_direction(x, y, flatX, flatY)) / 5);
        aimDir = ballDir;
        x = lerp(atX, flatX, returnLerp);
        y = lerp(atY, flatY, returnLerp);
        
        if (!place_meeting(x, y, o06__Slope))
            returnLerp = 1;
        else
            returnLerp = approach(returnLerp, 1, 0.01);
    }
    else
    {
        playerCollide = true;
    }
}
else
{
    isMoving = true;
    aimDir = ballDir;
    
    with (myBody)
        visible = true;
    
    with (myHead)
        visible = true;
    
    if (isRamming)
        fric = 0.2;
    else
        fric = 0.08;
    
    if (!place_meeting(x, y, o06__Slope) && !place_meeting(x, y, o06__Wall))
    {
        flatX = x;
        flatY = y;
    }
}

if (ballSpeed > 0 && z == 0)
    scr06_SetMovement(UnknownEnum.Value_1, max(ballSpeed - fric, 0), ballDir, false);

scr06_HandleMovement();
scr06_HandleMovementZ();

enum UnknownEnum
{
    Value_1 = 1
}
