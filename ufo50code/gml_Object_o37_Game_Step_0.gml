if (noAmmoCount > 0)
    noAmmoCount--;

if (state == -1)
{
    scrGetInput(0);
    
    if (fire2)
        skipCount++;
    else
        skipCount = 0;
    
    if (skipCount >= 80)
    {
        muteBGM();
        stateBGM = 0;
        scrSfx(soundIntroUFOCrash, 50);
        state = 0;
        substate = 0;
        cutCount = 60;
        shakeCount = 60;
        
        if (!verify(o37_Player))
            instance_create(640, 160, o37_Player);
        
        scrResetSpeedRun();
        
        with (o37_SmokePuff)
            instance_destroy();
        
        with (o37_cutOpening)
            visible = false;
        
        with (o37_cutAsteroid)
            instance_destroy();
        
        with (o37_UFOFly)
        {
            visible = false;
            alarm[0] = -1;
            state = 0;
            x = origX;
            y = origY;
            xVel = 0;
            yVel = 0;
            moveCount = 0;
            shakeCount = 0;
        }
        
        set_view(384, 48);
        exit;
    }
    
    if (substate == 0)
    {
        if (cutCount == 240)
            scrSfx(soundIntroEstablish, 50);
        
        if (cutCount > 0)
        {
            cutCount -= 1;
        }
        else
        {
            scrSfx(o37_Game.soundIntroInterior, 50);
            cutCount = 240;
            substate += 1;
            
            with (o37_UFOFly)
                visible = false;
            
            with (o37_cutOpening)
                visible = true;
        }
    }
    else if (substate == 1)
    {
        if (cutCount > 0)
        {
            cutCount -= 1;
        }
        else
        {
            cutCount = 200;
            substate += 1;
            
            with (o37_UFOFly)
                visible = true;
            
            with (o37_cutOpening)
                visible = false;
            
            instance_create(camera_get_view_x(view_get_camera(0)) + 384 + 64, camera_get_view_y(view_get_camera(0)) - 128, o37_cutAsteroid);
        }
    }
    else if (substate == 2)
    {
        if (cutCount > 0)
        {
            cutCount -= 1;
        }
        else
        {
            cutCount = 200;
            substate += 1;
            
            with (o37_UFOFly)
                visible = false;
            
            with (o37_cutAsteroid)
                visible = false;
            
            with (o37_SmokePuff)
                visible = false;
            
            with (o37_cutOpening)
            {
                sprite_index = s37_cutOpening2;
                visible = true;
            }
        }
    }
    else if (substate == 3)
    {
        if (cutCount > 0)
        {
            cutCount -= 1;
        }
        else
        {
            cutCount = 240;
            substate += 1;
            
            with (o37_UFOFly)
            {
                state = 2;
                visible = true;
            }
            
            with (o37_cutAsteroid)
                visible = true;
            
            with (o37_cutOpening)
                visible = false;
        }
    }
    else if (substate == 4)
    {
    }
}

if (!verify(oGame))
    exit;

if (state == 0)
{
    if (stateBGM == 0)
    {
        if (!instance_exists(oTextBox) && !oGame.fadeOut && !oGame.fadeIn)
        {
            if (tBGM++ >= 120)
            {
                if (room == rm37_Incremental)
                    scrBGM(bgm37_base);
                else if (currArea > -1)
                    scrBGM(bgm37_wildzone);
                else if (camera_get_view_x(view_get_camera(0)) < 2304 || camera_get_view_x(view_get_camera(0)) >= 3840)
                    scrBGM(bgm37_dungeon);
                
                tBGM = 0;
                stateBGM = 1;
            }
        }
    }
}

if (state == 1)
{
    if (instance_exists(o37_Player))
    {
        if (moveDir == 180)
        {
            if (o37_Player.x > (x - 32))
                o37_Player.x -= 1;
            
            if (camera_get_view_x(view_get_camera(0)) > (x - screenWidth))
                set_xview(camera_get_view_x(view_get_camera(0)) - 4);
            else
                state = 0;
        }
        else if (moveDir == 0)
        {
            if (o37_Player.x < (x + 32))
                o37_Player.x += 1;
            
            if (camera_get_view_x(view_get_camera(0)) < x)
                set_xview(camera_get_view_x(view_get_camera(0)) + 4);
            else
                state = 0;
        }
        else if (moveDir == 90)
        {
            if (o37_Player.y > (y - 32))
                o37_Player.y -= 1;
            
            if (camera_get_view_y(view_get_camera(0)) > ((areaY + areaHeight) - screenHeight))
            {
                set_yview(camera_get_view_y(view_get_camera(0)) - 4);
                
                if (camera_get_view_y(view_get_camera(0)) < ((areaY + areaHeight) - screenHeight))
                    set_yview((areaY + areaHeight) - screenHeight);
            }
            else
            {
                state = 0;
            }
        }
        else if (moveDir == 270)
        {
            if (o37_Player.y < (y + 32))
                o37_Player.y += 1;
            
            if (camera_get_view_y(view_get_camera(0)) < areaY)
            {
                set_yview(camera_get_view_y(view_get_camera(0)) + 4);
                
                if (camera_get_view_y(view_get_camera(0)) > areaY)
                    set_yview(areaY);
            }
            else
            {
                state = 0;
            }
        }
    }
    
    if (state == 0)
    {
        scrDeactivateOutsideArea(areaX, areaY, areaWidth, areaHeight);
        instance_activate_object(o37__DunEnter);
        instance_activate_object(o37_Teleporter);
        instance_activate_object(o37__Water);
        scr37_ProtectPlayer();
    }
}

if (state == 2)
{
    scrGetInput(0);
    
    if (shopInputTimer)
    {
        shopInputTimer--;
        exit;
    }
    
    var selPrev = sel;
    
    if (pressUp)
    {
        if (sel > 0)
            sel -= 1;
    }
    else if (pressDown)
    {
        if (sel < (shopItemsMax - 1) && shopItems[sel + 1] != "")
            sel += 1;
    }
    
    if (sel != selPrev)
        scrSfx(soundTextNavi, 20);
    
    if (fire2pressed)
    {
        if (sel == 0)
        {
            if (shopBought[sel] == 1)
            {
                scrSfx(soundShopNope, 70);
                msg = 0;
                shopInputTimer = 24;
            }
            else if (ingots >= 150)
            {
                scrSfx(soundUpgrade, 70);
                msg = 1;
                lastBought = sel;
                ingots -= 150;
                shopInputTimer = 24;
            }
            else
            {
                scrSfx(soundShopNope, 70);
                msg = 2;
                shopInputTimer = 24;
            }
        }
        else if (sel == 1)
        {
            if (shopBought[sel] == 1)
            {
                scrSfx(soundShopNope, 70);
                msg = 0;
                shopInputTimer = 24;
            }
            else if (science >= 100)
            {
                scrSfx(soundUpgrade, 70);
                msg = 1;
                lastBought = sel;
                instance_create(240, 64, o37_FertBag);
                science -= 100;
                shopInputTimer = 24;
            }
            else
            {
                scrSfx(soundShopNope, 70);
                msg = 2;
                shopInputTimer = 24;
            }
        }
        else if (sel == 2)
        {
            if (shopBought[sel] == 1)
            {
                scrSfx(soundShopNope, 70);
                msg = 0;
                shopInputTimer = 24;
            }
            else if (ingots >= 200 && silk >= 150)
            {
                scrSfx(soundUpgrade, 70);
                msg = 1;
                lastBought = sel;
                ingots -= 200;
                silk -= 150;
                shopInputTimer = 24;
            }
            else
            {
                scrSfx(soundShopNope, 70);
                msg = 2;
                shopInputTimer = 24;
            }
        }
        else if (sel == 3)
        {
            if (shopBought[sel] == 1)
            {
                scrSfx(soundShopNope, 70);
                msg = 0;
                shopInputTimer = 24;
            }
            else if (ingots >= 100 && science >= 300 && silk >= 100)
            {
                scrSfx(soundUpgrade, 70);
                msg = 1;
                lastBought = sel;
                instance_create(240, 544, o37_StaminPills);
                ingots -= 100;
                science -= 300;
                silk -= 100;
                shopInputTimer = 24;
            }
            else
            {
                scrSfx(soundShopNope, 70);
                msg = 2;
                shopInputTimer = 24;
            }
        }
        else if (sel == 4)
        {
            if (shopBought[sel] == 1)
            {
                scrSfx(soundShopNope, 70);
                msg = 0;
                shopInputTimer = 24;
            }
            else if (science >= 500 && silk >= 200)
            {
                scrSfx(soundUpgrade, 70);
                shopBought[0] = 1;
                msg = 1;
                lastBought = sel;
                science -= 500;
                silk -= 200;
                shopInputTimer = 24;
            }
            else
            {
                scrSfx(soundShopNope, 70);
                msg = 2;
                shopInputTimer = 24;
            }
        }
        else if (sel == 5)
        {
            if (shopBought[sel] == 1)
            {
                scrSfx(soundShopNope, 70);
                msg = 0;
                shopInputTimer = 24;
            }
            else if (science >= 1000 && ingots >= 1000)
            {
                scrSfx(soundUpgrade, 70);
                shipFuel = 1;
                instance_create(688, 128, o37_ShipFuel);
                msg = 1;
                lastBought = sel;
                science -= 1000;
                ingots -= 1000;
                shopInputTimer = 24;
            }
            else
            {
                scrSfx(soundShopNope, 70);
                msg = 2;
                shopInputTimer = 24;
            }
        }
        
        if (msg == 1)
            shopBought[sel] = 1;
    }
    else if (fire1pressed)
    {
        sel = 0;
        lastBought = -1;
        state = 0;
        
        with (o37_Player)
            skipFrame = true;
    }
}

if (!verify(oGame))
    exit;

if (reset)
{
    with (oPlayer)
    {
        x = 400;
        y = 192;
        faceLeft = false;
        direction = 270;
        sprite_index = s37_PlayerD;
    }
    
    reset = false;
}

if (room == rm37_Incremental2)
{
    if (meatTime > 0 && !instance_exists(oTextBox) && !oGame.fadeOut && !oGame.fadeIn && o37_Game.state != 1)
        meatTime -= 1;
    
    if (instance_exists(o37_Player))
    {
        if (meatTime < 60 && o37_Player.hp > 0)
        {
            muteBGM();
            
            if (verify(o37_Game))
                scrSfx(o37_Game.soundPilotDie, 80);
            
            with (o37_Player)
            {
                scr37_DropResources();
                hp = 0;
                invincibility = 12;
                blink = 12;
                alarm[11] = 1;
                moveCount = 120;
                alarm[10] = 1;
            }
        }
    }
}

if (verify(oGame) && room == rm37_Incremental)
{
    if (!oGame.fadeOut && !oGame.fadeIn && !instance_exists(oTextBox))
    {
        if (returnHome)
        {
            if (!textFirst)
                scrBGM(bgm37_stingReturn, false);
            
            if (returnDead)
                scrDrawTextBoxSplit(scrString("lost_everything_from_wild_zone"));
            else
                scrDrawTextBoxSplit(scrString("returned_safely_from_wild_zone"));
            
            with (oTextBox)
                height = 48;
            
            with (o37_Player)
                canCheck = false;
            
            with (o37_UFOFly)
                visible = false;
            
            returnHome = false;
            textFirst = true;
        }
        else if (tShipPart1 > 0 || tShipPart2 > 0 || tShipPart3 > 0)
        {
            var multipleParts = true;
            
            if (tShipPart1 > 0 && tShipPart2 == 0 && tShipPart3 == 0)
                multipleParts = false;
            
            if (tShipPart1 == 0 && tShipPart2 > 0 && tShipPart3 == 0)
                multipleParts = false;
            
            if (tShipPart1 == 0 && tShipPart2 == 0 && tShipPart3 > 0)
                multipleParts = false;
            
            if (!textFirst)
                scrBGM(bgm37_stingReturn, false);
            
            if (!textFirst)
            {
                if (multipleParts)
                    scrDrawTextBoxSplit(scrStringVal("found_ship_parts", newDrops));
                else
                    scrDrawTextBoxSplit(scrStringVal("found_ship_part", newDrops));
            }
            else if (multipleParts)
            {
                scrDrawTextBoxOpenedSplit(scrStringVal("found_ship_parts", newDrops));
            }
            else
            {
                scrDrawTextBoxOpenedSplit(scrStringVal("found_ship_part", newDrops));
            }
            
            with (oTextBox)
                height = 48;
            
            with (o37_Player)
                canCheck = false;
            
            tShipPart1 = 0;
            tShipPart2 = 0;
            tShipPart3 = 0;
            textFirst = true;
        }
        else if (tGear > 0)
        {
            if (!textFirst)
                scrBGM(bgm37_stingReturn, false);
            
            if (!textFirst)
                scrDrawTextBoxSplit(scrStringVal("found_gear", newDrops));
            else
                scrDrawTextBoxOpenedSplit(scrStringVal("found_gear", newDrops));
            
            with (oTextBox)
                height = 48;
            
            with (o37_Player)
                canCheck = false;
            
            tGear = 0;
            textFirst = true;
        }
        else if (newDrops > 0)
        {
            if (!textFirst)
                scrBGM(bgm37_stingReturn, false);
            
            if (!textFirst)
                scrDrawTextBoxSplit(scrStringVal("gumma_plants_made_drops", newDrops));
            else
                scrDrawTextBoxOpenedSplit(scrStringVal("gumma_plants_made_drops", newDrops));
            
            with (oTextBox)
                height = 48;
            
            with (o37_Player)
                canCheck = false;
            
            newDrops = 0;
            textFirst = true;
        }
        else if (newIngots > 0)
        {
            if (!textFirst)
                scrBGM(bgm37_stingReturn, false);
            
            if (!textFirst)
                scrDrawTextBoxSplit(scrStringVal("friends_made_ingots", newIngots));
            else
                scrDrawTextBoxOpenedSplit(scrStringVal("friends_made_ingots", newIngots));
            
            with (oTextBox)
                height = 48;
            
            with (o37_Player)
                canCheck = false;
            
            newIngots = 0;
            textFirst = true;
        }
        else if (newScience > 0)
        {
            if (!textFirst)
                scrBGM(bgm37_stingReturn, false);
            
            if (!textFirst)
                scrDrawTextBoxSplit(scrStringVal("friends_researched_science", newScience));
            else
                scrDrawTextBoxOpenedSplit(scrStringVal("friends_researched_science", newScience));
            
            with (oTextBox)
                height = 48;
            
            with (o37_Player)
                canCheck = false;
            
            newScience = 0;
            textFirst = true;
        }
        else if (newSilk > 0)
        {
            if (!textFirst)
                scrBGM(bgm37_stingReturn, false);
            
            if (!textFirst)
                scrDrawTextBoxSplit(scrStringVal("unktomi_spun_silk", newSilk));
            else
                scrDrawTextBoxOpenedSplit(scrStringVal("unktomi_spun_silk", newSilk));
            
            with (oTextBox)
                height = 48;
            
            with (o37_Player)
                canCheck = false;
            
            newSilk = 0;
            textFirst = true;
        }
    }
}

if (state == 1000)
{
    scrBGM(bgm37_dead);
    skipCount = 0;
    set_view(768, 0);
    shakeCount = 0;
    cutCount = 240;
    
    with (o37_UFOFly)
        visible = true;
    
    with (o37_cutOpening)
        visible = false;
    
    obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
    
    with (obj)
    {
        style = 3;
        fontType = 1;
        fontHeight = 16;
        scrollLines = 50;
        scrollMax = scrollLines;
        yShift += 64;
        textLingerTimer = 180;
        
        for (var n = 0; n < scrollLines; n++)
        {
            strScroll[n] = scrStringManual("game_credits_37_" + string(n + 1), 0);
            strScroll[n] = string_even(strScroll[n], 3);
        }
    }
    
    if (o37_Game.gold)
        scrWin(global.CHERRY_WIN);
    else
        scrWin(global.GOLD_WIN);
    
    state += 1;
}
else if (state == 1001)
{
    if (!instance_exists(oDCut))
    {
        state += 1;
        cutCount = 60;
    }
}
else if (state == 1002)
{
    if (cutCount > 0)
    {
        cutCount -= 1;
    }
    else
    {
        with (o37_UFOFly)
            visible = false;
        
        with (o37_cutOpening)
        {
            visible = true;
            
            if (o37_Game.gold)
                sprite_index = s37_cutEnd2;
            else
                sprite_index = s37_cutEnd;
        }
        
        state += 1;
        cutCount = 600;
    }
}
else if (state == 1003)
{
    if (cutCount > 0)
    {
        cutCount -= 1;
    }
    else
    {
        state = -1;
        substate = 1;
        currRun += 1;
        canPrestUp = 1;
        scr37_ResetData();
        
        with (o37_Player)
            instance_destroy();
        
        room_restart();
    }
}
