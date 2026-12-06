if (state == -1)
{
    if (instance_exists(oPlayer) && instance_exists(o46_Mas))
    {
        if (o46_Mas.camMode == 0)
        {
            with (oPlayer)
            {
                scrInputClear();
                fireCharge = 0;
                active = false;
            }
            
            with (o46_Mas)
                drawHUD = false;
            
            state = 1;
        }
    }
}

if (state == 0)
{
    if (t++ >= 240)
    {
        t = 0;
        
        with (oPlayer)
        {
            scrInputClear();
            fireCharge = 0;
            active = false;
        }
        
        with (o46_Mas)
            drawHUD = false;
        
        var res = instance_create(x, y, o46_Results);
        res.bonusTimer = bonusTimer;
        state = 90;
    }
}
else if (state == 1)
{
    if (t++ >= 2)
    {
        t = 0;
        siz += 16;
        
        if (siz >= 112)
            state = 2;
    }
}
else if (state == 2)
{
    if (t++ >= 30)
    {
        muteBGM();
        t = 0;
        
        if (!global.g46_practice && room != rm46_PhotoShoot06)
        {
            global.g46_map = true;
            global.g46_nohit = true;
            
            if (room == rm46_PhotoShoot01)
            {
                room_goto(rm46_PhotoShoot02);
            }
            else if (room == rm46_PhotoShoot02)
            {
                room_goto(rm46_PhotoShoot03);
            }
            else if (room == rm46_PhotoShoot03)
            {
                room_goto(rm46_PhotoShoot04);
            }
            else if (room == rm46_PhotoShoot04)
            {
                room_goto(rm46_PhotoShoot05);
            }
            else if (room == rm46_PhotoShoot05)
            {
                if (global.g46_letters[0] && global.g46_letters[1] && global.g46_letters[2])
                {
                    room_goto(rm46_PhotoShoot07);
                }
                else
                {
                    scrWin(global.GOLD_WIN);
                    
                    with (o46_Mas)
                    {
                        t = 0;
                        endingType = 0;
                        state = 60;
                    }
                    
                    state = 10;
                }
            }
            else if (room == rm46_PhotoShoot07)
            {
                scrWin(global.CHERRY_WIN);
                
                with (o46_Mas)
                {
                    t = 0;
                    endingType = 1;
                    state = 60;
                }
                
                state = 10;
            }
            
            scrSaveGame(0);
        }
        else
        {
            scrExitToTitleScreen();
        }
    }
}
