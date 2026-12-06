if (!verify(o47_Control))
    exit;

if (!verify(o47_Player))
    exit;

switch (state)
{
    case 0:
        rech += hExpandRate;
        hExpandRate *= 1.075;
        
        if (rech > 216)
        {
            statetimer++;
            
            if (o47_Control.level < 3)
            {
                if (statetimer > 150)
                {
                    statetimer = 0;
                    state = 1;
                }
            }
            else
            {
                if (o47_Control.ending == 0 && statetimer > 240)
                {
                    o47_Control.ending = 1;
                    
                    if (o47_Player.pscore < o47_Control.CHERRY_GOAL)
                        scrWin(global.GOLD_WIN);
                    else
                        scrWin(global.CHERRY_WIN);
                    
                    scrSaveGame(0);
                }
                
                if (statetimer > 480)
                {
                    with (o47_Control)
                    {
                        scrBGM(stageBGM[0]);
                        alarm[0] = -1;
                        level = 4;
                    }
                    
                    drawwhite = false;
                    ditherindex = 8;
                    statetimer = 0;
                    state = 11;
                }
            }
        }
        
        break;
    
    case 1:
        if (ditherindex < 8)
            ditherindex += 0.16666666666666666;
        else
            drawwhite = false;
        
        statetimer++;
        
        if (statetimer == 180 || statetimer == 300)
        {
            with (o47_Control)
                scrSfx(soundResultsTextNormal, 80);
        }
        
        if (statetimer == 360)
        {
            if (misstimes)
            {
                with (o47_Control)
                    scrSfx(soundResultsTextNormal, 80);
            }
            else
            {
                with (o47_Control)
                    scrSfx(soundResultsTextSpecial, 80);
            }
        }
        
        if (statetimer > 660)
        {
            statetimer = 0;
            
            if (!misstimes)
            {
                with (o47_Control)
                    scrSfx(soundBonusBegin, 80);
                
                instance_create(192, 128, o47_PongBall);
                state = 3;
            }
            else
            {
                ditherindex = 60;
                state = 5;
            }
        }
        
        break;
    
    case 3:
        if (!instance_exists(o47_PongBall))
        {
            ditherindex = 0;
            
            if (!levelchanged)
            {
                with (o47_Control)
                    alarm[0] = 120;
                
                event_user(0);
            }
            
            state = 4;
        }
        
        break;
    
    case 4:
        ditherindex--;
        
        if (ditherindex < -100)
            state = 5;
        
        break;
    
    case 5:
        ditherindex--;
        
        if (!levelchanged)
        {
            with (o47_Control)
                alarm[0] = 180;
            
            event_user(0);
        }
        
        if (ditherindex < -100)
            instance_destroy();
        
        break;
    
    case 11:
        ditherindex -= (1/30);
        
        if (ditherindex <= 0)
            statetimer++;
        
        if (statetimer > 240)
        {
            with (o47_Control)
                scrSfx(soundResultsTextNormal, 80);
            
            statetimer = 0;
            state = 12;
        }
        
        break;
    
    case 12:
        statetimer++;
        
        if (statetimer == 120)
        {
            with (o47_Control)
                scrSfx(soundResultsTextNormal, 80);
        }
        
        if (statetimer == 180)
        {
            if (misstimes)
            {
                with (o47_Control)
                    scrSfx(soundResultsTextNormal, 80);
            }
            else
            {
                with (o47_Control)
                    scrSfx(soundResultsTextSpecial, 80);
            }
        }
        
        if (statetimer >= 480)
        {
            statetimer = 0;
            state = 13;
        }
        
        break;
    
    case 13:
        statetimer++;
        
        if (statetimer == 60 || statetimer == 240)
        {
            with (o47_Control)
                scrSfx(soundResultsTextNormal, 80);
        }
        
        if (statetimer == 360)
        {
            if (misstimes)
            {
                with (o47_Control)
                    scrSfx(soundResultsTextNormal, 80);
            }
            else
            {
                with (o47_Control)
                    scrSfx(soundResultsTextSpecial, 80);
            }
        }
        
        if (statetimer > 780)
        {
            o47_Control.ending = 2;
            statetimer = 0;
            state = 14;
        }
        
        break;
}
