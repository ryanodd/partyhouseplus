if (global.textboxExists)
{
    ballSpeed = max(ballSpeed - fric, 0);
    exit;
}

if (state == UnknownEnum.Value_1 || state == UnknownEnum.Value_2)
{
    with (myBody)
        visible = false;
    
    with (myHead)
        visible = false;
    
    ballSpeed = 0;
    
    if (miscCount > 0)
        miscCount -= 1;
    else
        instance_destroy();
    
    exit;
}

if (ballSpeed <= 0.1 || !isMoving)
{
    var _resetPos = scr06_EnemyOutOfView();
    
    if (_resetPos > 0)
    {
        if (_resetPos == 2)
        {
            event_user(1);
            exit;
        }
        
        if (returnLerp == 1)
            exit;
    }
    
    if (isMoving)
    {
        atX = x;
        atY = y;
        isMoving = false;
    }
    
    if (isRamming)
        isRamming = false;
    
    bumpedSpin = false;
    
    if (returnLerp >= 1)
    {
        ballSpeed = approach(ballSpeed, 0, 0.1);
        playerCollide = true;
        var _dir = round(point_direction(x, y, o06_zPlayer.x, o06_zPlayer.y) / 90) * 90;
        
        if (!place_meeting(x, y, o06_Bush))
        {
            if (place_meeting(x + 16, y, o06__Wall) || place_meeting(x + 16, y, o06__Slope) || place_meeting(x + 16, y, o06_WallShort))
                _dir = clamp(_dir, 90, 270);
            
            if (place_meeting(x, y + 16, o06__Wall) || place_meeting(x, y + 16, o06__Slope) || place_meeting(x, y + 16, o06_WallShort))
                _dir = clamp(_dir, 0, 180);
            
            if ((place_meeting(x, y - 16, o06__Wall) || place_meeting(x, y - 16, o06__Slope) || place_meeting(x, y - 16, o06_WallShort)) && _dir > 0)
                _dir = clamp(_dir, 180, 360);
            
            if (place_meeting(x - 16, y, o06__Wall) || place_meeting(x - 16, y, o06__Slope) || place_meeting(x - 16, y, o06_WallShort))
            {
                if (_dir < 180)
                    _dir = clamp(_dir, 0, 90);
                else
                    _dir = clamp(_dir, 270, 360);
            }
        }
        
        if (!o06_zPlayer.isMoving)
        {
            ballDir -= (angle_difference(ballDir, _dir) / 5);
            aimDir = ballDir;
        }
        else
        {
            ballDir = round(ballDir / 90) * 90;
            
            if (abs(angle_difference(_dir, ballDir)) < 20 && o06_zPlayer.z <= 8 && (abs(x - o06_zPlayer.x) <= 10 || abs(y - o06_zPlayer.y) <= 10) && (place_meeting(x, y, o06_Bush) || collision_line(x, y, o06_zPlayer.x, o06_zPlayer.y, o06__Wall, 1, 0) == -4) && collision_line(x, y, o06_zPlayer.x, o06_zPlayer.y, o06__Slope, 1, 0) == -4 && collision_line(x, y, o06_zPlayer.x, o06_zPlayer.y, o06_WallShort, 1, 0) == -4 && (abs(x - o06_zPlayer.x) < 128 && abs(y - o06_zPlayer.y) < 96))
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
        ballDir -= (angle_difference(ballDir, point_direction(x, y, xstart, ystart)) / 5);
        aimDir = ballDir;
        x = lerp(atX, xstart, returnLerp);
        y = lerp(atY, ystart, returnLerp);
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
    
    if (!bumpedSpin)
        aimDir = ballDir;
    else
        aimDir += (ballSpeed * 20);
    
    with (myBody)
        visible = true;
    
    with (myHead)
        visible = true;
    
    if (isRamming)
        fric = 0.2;
    else
        fric = 0.08;
}

if (ballSpeed > 0 && z == 0)
    scr06_SetMovement(UnknownEnum.Value_1, max(ballSpeed - fric, 0), ballDir, false);

scr06_HandleMovement();
scr06_HandleMovementZ();

enum UnknownEnum
{
    Value_1 = 1,
    Value_2
}
