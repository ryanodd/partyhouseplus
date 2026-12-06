if (!visible)
    exit;

if (shakeCount > 0)
    shakeCount -= 1;

if (state == 0)
{
    yVel = sin(moveCount + 1.5707963267948966) * 1.5;
    moveCount -= 0.1;
}
else if (state == 1)
{
    yVel = sin(moveCount + 1.5707963267948966) * 2;
    moveCount -= 0.1;
}
else if (state == 2)
{
    if (xVel < 6)
        xVel += 0.04;
    
    if (yVel < 4)
        yVel += 0.05;
    
    if (y > (camera_get_view_y(view_get_camera(0)) + 216 + 96) && visible)
    {
        muteBGM();
        
        with (o37_Game)
        {
            stateBGM = 0;
            scrSfx(o37_Game.soundIntroUFOCrash, 50);
            set_view(384, 48);
            state = 0;
            substate = 0;
            cutCount = 60;
            shakeCount = 60;
            
            if (!verify(o37_Player))
                instance_create(640, 160, o37_Player);
            
            scrResetSpeedRun();
        }
        
        with (o37_SmokePuff)
            instance_destroy();
        
        with (o37_cutOpening)
            visible = false;
        
        with (o37_cutAsteroid)
            instance_destroy();
        
        visible = false;
        alarm[0] = -1;
        state = 0;
        x = origX;
        y = origY;
        xVel = 0;
        yVel = 0;
        moveCount = 0;
        shakeCount = 0;
        exit;
    }
}

x += xVel;
y += yVel;
