for (var i = 0; i < 3; i++)
{
    if (tDamageFeedback[i] > 0)
        tDamageFeedback[i]--;
    else if (lifePre[i] > global.g19_life[i])
        lifePre[i] = max(lifePre[i] * 0.95, global.g19_life[i]);
}

if (swimState == 0)
{
    if (tSpawn <= 0)
    {
        if (room != rm19_divers03)
        {
            var xCol = camera_get_view_x(view_get_camera(0)) + 224;
            var yCol = camera_get_view_y(view_get_camera(0)) + 112;
            var cCol2, cCol1;
            
            if (room == rm19_divers01)
            {
                cCol1 = 112;
                cCol2 = 208;
            }
            else if (room == rm19_divers04)
            {
                cCol1 = 16;
                cCol2 = 192;
            }
            else if (room == rm19_divers06)
            {
                cCol1 = 8;
                cCol2 = 96;
            }
            else
            {
                cCol1 = 112;
                cCol2 = 208;
            }
            
            if (collision_circle(xCol, yCol, cCol2, o19_eSpawn, 0, 1))
            {
                tSpawn = eSpawnRate + scrChoose(0, 100, 200, 300);
                var cnum = 0;
                var ccount = instance_number(o19_eSpawn);
                var ccollision;
                
                for (var i = 0; i < ccount; i++)
                    ccollision[i] = instance_find(o19_eSpawn, i);
                
                var clist;
                
                for (var i = 0; i < ccount; i++)
                {
                    if (collision_circle(xCol, yCol, cCol2, ccollision[i], 0, 1) && !collision_circle(xCol, yCol, cCol1, ccollision[i], 0, 1))
                    {
                        clist[cnum] = ccollision[i];
                        cnum++;
                    }
                }
                
                if (cnum > 0)
                {
                    var spawner = clist[scrIRandomRange(0, cnum - 1)];
                    scr19_EnemyMapSpawn(spawner.x + 8, spawner.y + 8);
                }
            }
            else
            {
                tSpawn = 300;
            }
        }
        else
        {
            tSpawn = scrChoose(30, 60, 90, 180);
            scr19_EnemyMapSpawn(camera_get_view_x(view_get_camera(0)) + scrChoose(-16, 400), (floor(camera_get_view_y(view_get_camera(0)) / 16) * 16) + (scrIRandomRange(6, 13) * 16));
        }
    }
}
else if (swimState == 10)
{
    if (tMenuDly > 0)
        tMenuDly--;
    else
        scrGetInput(0);
    
    if (fire2pressed)
    {
        with (o19__allPar)
            active = true;
        
        swimState = 0;
        drawCoin = false;
        drawRelic = false;
        
        with (oPlayer)
        {
            swimActive = true;
            inputDly = 1;
        }
    }
}
else if (swimState == 20)
{
    if (tMenuDly)
        tMenuDly--;
    else
        scrGetInput(0);
    
    if (t++ >= 8)
        t = 0;
    
    if (subMenu == 0)
    {
        if (!pageInit)
        {
            pageLen++;
            cantSet[pageLen] = 0;
            
            if (global.g19_invUses[pageLen] == 0)
                cantSet[pageLen] = 1;
            else if ((global.g19_invUses[pageLen] / ds_grid_get(global.g19_dsItem, global.g19_invEquip[pageLen], 4)) <= 0.25)
                cantSet[pageLen] = 2;
            
            if (pageLen == 5)
                pageInit = true;
        }
        else
        {
            var menuSelPrev = menuSel;
            menuSel = scr19_MenuInput(pressUp, pressDown, menuSel, 0, 6, true);
            
            if (menuSel != menuSelPrev)
                scrSfx(soundListNavi, 10);
            
            var reactivate = false;
            
            if (fire2pressed)
            {
                if (menuSel < 6)
                {
                    if (global.g19_invEquip[menuSel] != -1 && global.g19_invUses[menuSel] != 0)
                    {
                        if ((global.g19_invEquip[menuSel] >= 60 && global.g19_invEquip[menuSel] < 80) || global.g19_invEquip[menuSel] == 9)
                        {
                            scrSfx(soundItemSet, 15);
                            menuSel2 = 0;
                            subMenu = 2;
                        }
                        else if (global.g19_invEquip[menuSel] == 80)
                        {
                            scrSfx(soundBombDrop, 35);
                            global.g19_invUses[menuSel]--;
                            
                            if (instance_exists(oPlayer))
                                instance_create(oPlayer.x, oPlayer.y, o19_Bomb);
                            
                            reactivate = true;
                        }
                        else if (global.g19_invEquip[menuSel] == 81)
                        {
                            scrSfx(soundMist, 40);
                            global.g19_invUses[menuSel]--;
                            global.g19_misty = 5000;
                            
                            with (o19_Lizard)
                            {
                                misty = true;
                                mySprite = 1;
                                sprite_index = sLizard[mySprite][mySpriteSub];
                                
                                for (var i = 0; i < 3; i++)
                                {
                                    var fxx = x + lengthdir_x(12, 120 * i) + scrIRandomRange(-4, 4);
                                    var fxy = y + lengthdir_y(12, 120 * i) + scrIRandomRange(-4, 4);
                                    var fx = scrFX(s19_FxMist, 0.1, fxx, fxy);
                                    fx.direction = 90;
                                    fx.speed = scrRandomRange(0, 0.5);
                                    fx.depth = depth - 1;
                                }
                            }
                            
                            reactivate = true;
                        }
                        else
                        {
                            if (bgmMode == 0)
                                muteBGM();
                            
                            scrSfx(soundTextbox, 30);
                            swimState = 10;
                            textBoxLines = 1;
                            textBox[0] = scrString("does_nothing");
                        }
                    }
                    else
                    {
                        scrSfx(soundNope, 15);
                    }
                }
                else
                {
                    reactivate = true;
                }
            }
            else if (fire1pressed)
            {
                scrSfx(soundDeselect, 20);
                reactivate = true;
            }
            
            if (reactivate)
            {
                if (bgmMode == 0)
                    muteBGM();
                
                t = 0;
                swimState = 0;
                
                with (o19__allPar)
                    active = true;
                
                if (instance_exists(oPlayer))
                {
                    oPlayer.swimActive = true;
                    oPlayer.inputDly = 1;
                }
            }
        }
    }
    else if (subMenu == 2)
    {
        var menuSelPrev = menuSel2;
        menuSel2 = scr19_MenuInput(pressUp, pressDown, menuSel2, 0, 2, true);
        
        if (menuSelPrev != menuSel2)
            scrSfx(soundTargetNavi, 10);
        
        if (fire2pressed)
        {
            if (bgmMode == 0)
                muteBGM();
            
            global.g19_invUses[menuSel]--;
            
            if (global.g19_invEquip[menuSel] == 65)
            {
                if (global.g19_alive[menuSel2])
                {
                    scrSfx(soundTextbox, 30);
                    textBoxLines = 1;
                    textBox[0] = scrString("you_missed");
                }
                else
                {
                    scrSfx(soundRevive, 40);
                    global.g19_alive[menuSel2] = true;
                    global.g19_life[menuSel2] = lifeMax[menuSel2];
                    textBoxLines = 1;
                    textBox[0] = scrStringVal("back_to_life", global.g19_lizName[menuSel2]);
                    
                    with (o19_Lizard)
                    {
                        for (var i = 0; i < 3; i++)
                        {
                            var fxx = x + lengthdir_x(12, 120 * i) + scrIRandomRange(-4, 4);
                            var fxy = y + lengthdir_y(12, 120 * i) + scrIRandomRange(-4, 4);
                            var fx = scrFX(s19_FxHeal, 0.2, fxx, fxy);
                            fx.direction = 90;
                            fx.speed = scrRandomRange(0, 0.5);
                            fx.depth = depth - 1;
                        }
                    }
                }
            }
            else if (global.g19_alive[menuSel2])
            {
                scrSfx(soundHeal, 40);
                healDeal = ds_grid_get(global.g19_dsItem, global.g19_invEquip[menuSel], 3) * 10;
                healDeal = floor(healDeal * scrRandomRange(0.9, 1.1));
                
                if ((global.g19_life[menuSel2] + healDeal) > lifeMax[menuSel2])
                    healDeal = lifeMax[menuSel2] - global.g19_life[menuSel2];
                
                global.g19_life[menuSel2] += healDeal;
                textBoxLines = 1;
                textBox[0] = scrStringVal("regains_health", global.g19_lizName[menuSel2], string(healDeal));
                
                with (o19_Lizard)
                {
                    for (var i = 0; i < 3; i++)
                    {
                        var fxx = x + lengthdir_x(12, 120 * i) + scrIRandomRange(-4, 4);
                        var fxy = y + lengthdir_y(12, 120 * i) + scrIRandomRange(-4, 4);
                        var fx = scrFX(s19_FxHeal, 0.2, fxx, fxy);
                        fx.direction = 90;
                        fx.speed = scrRandomRange(0, 0.5);
                        fx.depth = depth - 1;
                    }
                }
            }
            else
            {
                scrSfx(soundTextbox, 30);
                textBoxLines = 1;
                textBox[0] = scrString("you_missed");
            }
            
            swimState = 10;
        }
        else if (fire1pressed)
        {
            subMenu = 0;
        }
    }
}

if (stateTrans == 1 || stateTrans == 2)
{
    if (tTrans++ >= 4)
    {
        tTrans = 0;
        stepTrans++;
        
        if (stepTrans == 20)
        {
            stepTrans = 0;
            
            if (stateTrans == 1)
            {
                if (modeTrans == 0)
                {
                    menuSel = 0;
                    stateTrans = 10;
                    exit;
                }
                else
                {
                    if (o19_Mas.bgmMode == 1)
                        muteBGM();
                    
                    room_goto(global.g19_spawnroom);
                    exit;
                }
            }
            
            stateTrans = 0;
        }
    }
}
else if (stateTrans == 10)
{
    if (tTrans++ >= 45)
    {
        tTrans = 0;
        stateTrans = 0;
        t = 0;
        
        with (oPlayer)
            instance_destroy();
        
        with (o19_Veil)
            instance_destroy();
        
        if (global.g19_pearlCount > 0)
        {
            var currPearlItem = global.g19_pearlContent[global.g19_pearlCount];
            var pearlItemName = ds_grid_get(global.g19_dsItem, currPearlItem, 0);
            pearlItemType = ds_grid_get(global.g19_dsItem, currPearlItem, 1);
            pearlItemElm = ds_grid_get(global.g19_dsItem, currPearlItem, 2);
            textBoxLines = 1;
            textBox[0] = scrStringVal("inside_pearl", "%% " + pearlItemName);
            currMenu = 5;
        }
        else
        {
            iRest = 0;
            currMenu = 6;
        }
        
        state = 0;
    }
}
