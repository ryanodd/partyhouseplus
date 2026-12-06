if (tPrize > 0)
    tPrize--;

if (state == 0)
{
    if (t == 0)
        scrBGM(bgm31_bonus);
    
    if (t++ >= 110)
    {
        t = 999;
        state = 10;
    }
}

if (state == 10)
{
    if (t++ >= 10)
    {
        t = 0;
        
        if (step < 5)
        {
            if (instance_exists(oPlayer))
            {
                var pcount = instance_number(oPlayer);
                
                for (var i = 0; i < pcount; i++)
                {
                    var p = instance_find(oPlayer, i);
                    
                    if (p.y <= 32)
                    {
                        step = 5;
                        break;
                    }
                }
            }
        }
        
        if (t3++ >= 2)
        {
            t3 = 0;
            
            with (oPlayer)
                state = 1;
        }
        
        step++;
        
        if (step == 6)
        {
            with (o31_mgFloor)
            {
                if (y == 176)
                    warn = true;
            }
        }
        else if (step == 8)
        {
            step = 0;
            t = 0;
            rowOddEven = ++rowOddEven % 2;
            
            for (var i = 0; i < MAP_WIDTH; i++)
            {
                var j = MAP_HEIGHT - 1;
                
                while (j > 0)
                {
                    levelMap[i][j] = levelMap[i][j - 1];
                    j--;
                }
            }
            
            yPathCheck[0] = min(yPathCheck[0] + 1, MAP_HEIGHT - 1);
            
            with (o31_mgFloor)
            {
                y += 16;
                depth -= 10;
                
                if (y > 176)
                    instance_destroy();
            }
            
            with (oPlayer)
            {
                if (state < 20)
                    y += 16;
            }
            
            with (oEnemy)
            {
                y += 16;
                depth -= 10;
                
                if (y > 176)
                    instance_destroy();
            }
            
            with (oHarm)
            {
                y += 16;
                depth -= 10;
                
                if (y > 176)
                    instance_destroy();
            }
            
            with (o31_mgCoin)
            {
                y += 16;
                depth -= 10;
                
                if (y > 176)
                    instance_destroy();
            }
            
            with (o31_mgExplosion)
                y += 16;
            
            latestRowType = scr31_mgRow(0, ROW_GENERATE_NORMAL);
        }
    }
    
    if (tUfo-- == 0)
    {
        switch (ufoSpawn)
        {
            case 0:
                tUfo = 210;
                break;
            
            case 1:
                tUfo = scrChoose(180, 210);
                break;
            
            case 2:
                tUfo = scrChoose(120, 180, 210);
                break;
            
            case 3:
                tUfo = scrChoose(30, 120, 180, 210);
                break;
        }
        
        if (ufoSpawn < 3)
            ufoSpawn++;
        
        var i = scrIRandom(2);
        
        if (i == 0)
        {
            var ufo = instance_create(-128, scrIRandom(11) * 16, o31_mgUfo);
            ufo.dir = 0;
        }
        else if (i == 1)
        {
            var ufo = instance_create(224, scrIRandom(11) * 16, o31_mgUfo);
            ufo.dir = 180;
        }
        else
        {
            var ufo = instance_create(scrIRandom(6) * 16, -128, o31_mgUfo);
            ufo.dir = 270;
        }
    }
}
else if (state == 90)
{
    if (tResults++ >= 90)
    {
        tResults = 0;
        state++;
    }
}
else if (state == 91)
{
    if (prizePool > 0 || global.g31_ticket > 0)
    {
        if (!gardenGoalTrig)
        {
            scrWin(global.GARDEN_WIN);
            gardenGoalTrig = true;
        }
        
        if (tResults++ >= 60)
        {
            scrSfx(soundMinigameExtendGet, 70);
            tResults -= 15;
            
            if (prizePool > 0)
                prizePool--;
            else
                global.g31_ticket--;
            
            for (var i = 0; i < global.numPlayers; i++)
            {
                global.g31_life[i]++;
                global.g31_life[i] = min(global.g31_life[i], 9);
            }
        }
    }
    else
    {
        scrGetInput(0);
        
        if (fire2pressed)
        {
            muteBGM();
            tResults = 0;
            state = 92;
        }
    }
}
else if (state == 92)
{
    if (tResults++ >= 30)
        room_goto(level[global.g31_level]);
}

if (coinFlash++ == 7)
    coinFlash = 0;

sec++;
