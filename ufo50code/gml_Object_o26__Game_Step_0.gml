if (!verify(oGame))
    exit;

if (state == -99)
{
    if (miscCount++ >= 300)
    {
        scrSaveGame(0);
        scrHighscore(global.currGameID, highscoreEntry[0], highscoreEntry[1]);
        scrExitToTitleScreen();
    }
}
else if (state == -10)
{
    scrGetInput(0);
    var _charselPrevious = charsel;
    
    if (pressRight)
    {
        charsel = 1;
        o26_CharSel1.val = 0;
        o26_CharSel2.val = 1;
    }
    else if (pressLeft)
    {
        charsel = 0;
        o26_CharSel1.val = 1;
        o26_CharSel2.val = 0;
    }
    
    if (charsel != _charselPrevious)
        scrSfx(soundNavi, 20);
    
    if (fire2pressed)
    {
        scrSfx(soundSelect, 25);
        miscCount = 90;
        
        with (o26_CharSel1)
        {
            if (val == 1)
                alarm[0] = 1;
        }
        
        with (o26_CharSel2)
        {
            if (val == 1)
                alarm[0] = 1;
        }
        
        state = -9;
    }
}
else if (state == -9)
{
    if (miscCount > 0)
    {
        miscCount--;
    }
    else
    {
        state = -1;
        
        if (stateBGM == 0)
        {
            scrBGM(bgm26_stingStart, false);
            stateBGM = 1;
        }
        
        set_view(0, 0);
        scrDeactivateOutsideView(0, 96);
        
        if (charsel == 0)
        {
            instance_create(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 64, o26_BigBall);
            
            with (o26_Player1)
            {
                event_user(6);
                state = 99;
            }
            
            with (o26_Player2)
                instance_destroy();
        }
        else
        {
            obj = instance_create(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 64, o26_BigBall);
            obj.player = 1;
            obj.endX = 352;
            
            with (o26_Player2)
            {
                player = 0;
                event_user(6);
                state = 99;
            }
            
            with (o26_Player1)
                instance_destroy();
        }
    }
}
else if (state == -8)
{
    if (miscCount > 0)
    {
        miscCount--;
    }
    else
    {
        state = -1;
        
        if (stateBGM == 0)
        {
            scrBGM(bgm26_stingStart, false);
            stateBGM = 1;
        }
        
        instance_create(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 64, o26_BigBall);
        
        with (o26_Player1)
        {
            event_user(6);
            state = 99;
        }
        
        obj = instance_create(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 64, o26_BigBall);
        obj.player = 1;
        obj.endX = 352;
        
        with (o26_Player2)
        {
            player = 1;
            otherPlayer = o26_Player1;
            event_user(6);
            state = 99;
        }
        
        o26_Player1.otherPlayer = o26_Player2;
    }
}
else if (state == 0)
{
    if (dispLevelCount > 0)
        dispLevelCount -= 1;
    
    if (verify(o26_eRef))
        global.solutionState = true;
    else
        global.solutionState = false;
    
    if (endOfLevel)
    {
        if (timerScoreCount > 0)
        {
            timerScoreCount -= 1;
        }
        else if (timerScore > 0)
        {
            timerScore -= 20;
            
            with (o26__Player)
            {
                if (myLives > 0)
                {
                    myScore += 20;
                    
                    if (livesProgress < 5 && myScore >= scoreThresh[livesProgress])
                    {
                        obj = instance_create(x, y, o26_fxPoints);
                        event_user(4);
                    }
                }
            }
        }
    }
}
else if (state == 1)
{
    if (camera_get_view_x(view_get_camera(0)) < endX)
    {
        set_xview(camera_get_view_x(view_get_camera(0)) + 4);
        
        with (o26_BigBall)
            x += 4;
        
        with (oFX_StarRotate)
            x += 4;
    }
    else
    {
        state = 0;
        dispLevelCount = dispLevelCountMax;
    }
}
