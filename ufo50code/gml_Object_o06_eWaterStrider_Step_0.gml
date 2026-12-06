if (scr06_EnemyHandleCutscene())
    exit;

if (ballSpeed > 0)
{
    scr06_SetMovement(UnknownEnum.Value_1, max(0, ballSpeed - fric), ballDir, false);
    
    if (ballSpeed < 2)
        fric = 0.02;
    else
        fric = 0;
    
    image_speed = ballSpeed / 10;
    isMoving = false;
    
    if (!position_meeting(x, y, o06_Water))
    {
        x = waterX;
        y = waterY;
        var _colx = false;
        var _coly = false;
        
        repeat (ceil(abs(ballSpeedHorz)) + 4)
        {
            x += lengthdir_x(1, point_direction(0, 0, ballSpeedHorz, ballSpeedVert));
            
            if (!position_meeting(x, y, o06_Water))
            {
                _colx = true;
                break;
            }
        }
        
        if (_colx)
        {
            x = waterX;
            scr06_SetMovement(UnknownEnum.Value_0, -ballSpeedHorz * 0.8, ballSpeedVert, false);
        }
        else
        {
            x = waterX;
            
            repeat (ceil(abs(ballSpeedVert)) + 4)
            {
                y += lengthdir_y(1, point_direction(0, 0, ballSpeedHorz, ballSpeedVert));
                
                if (!position_meeting(x, y, o06_Water))
                {
                    _coly = true;
                    break;
                }
            }
            
            if (_coly)
            {
                y = waterY;
                scr06_SetMovement(UnknownEnum.Value_0, ballSpeedHorz, -ballSpeedVert * 0.8, false);
            }
        }
    }
    else
    {
        waterX = x;
        waterY = y;
        x += ballSpeedHorz;
        y += ballSpeedVert;
        ballSpeed = point_distance(0, 0, ballSpeedHorz, ballSpeedVert);
    }
}
else
{
    image_speed = 0.2;
    
    if (scr06_EnemyOutOfView() > 0)
    {
        aimDir = ((xstart / 16) * 45) % 360;
        exit;
    }
    
    if (instance_exists(o06_zPlayer))
    {
        if (!o06_zPlayer.isMoving)
        {
            if (!canMimic)
            {
                aimOffset = scrIRandomRange(2, 4) * 45;
                dir = -dir;
            }
            
            canMimic = true;
            playerCollide = true;
        }
        
        if (canMimic)
        {
            if (o06_zPlayer.ballSpeed > 0)
            {
                scr06_SetMovement(UnknownEnum.Value_1, o06_zPlayer.ballSpeed, aimDir, false);
                isMoving = true;
                canMimic = false;
            }
            else
            {
                aimDir = o06_zPlayer.aimDir - (aimOffset * dir);
            }
        }
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1
}
