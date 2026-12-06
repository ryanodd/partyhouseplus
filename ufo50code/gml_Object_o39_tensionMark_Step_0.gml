if (state == 0)
{
    scrGetInput(0);
    
    if (fire1pressed || fire2pressed)
    {
        if (faceLeft)
        {
            faceLeft = false;
            hspeed = 0;
            state = 1;
        }
        else
        {
            faceLeft = true;
            hspeed = 0;
            state = 1;
        }
    }
    else if (pressLeft)
    {
        if (!faceLeft)
        {
            faceLeft = true;
            hspeed = 0;
            state = 1;
        }
    }
    else if (pressRight)
    {
        if (faceLeft)
        {
            faceLeft = false;
            hspeed = 0;
            state = 1;
        }
    }
    
    if (faceLeft)
    {
        if (x <= (camera_get_view_x(view_get_camera(0)) + 40))
        {
            faceLeft = false;
            hspeed = 0;
            state = 1;
        }
    }
    else if (x >= (camera_get_view_x(view_get_camera(0)) + 344))
    {
        faceLeft = true;
        hspeed = 0;
        state = 1;
    }
}
else if (state == 1)
{
    if (instance_position(x, y, o39_tensionGoal))
    {
        if (faceLeft)
            image_index = 1;
        else
            image_index = 2;
        
        with (o39_tensionGoal)
            safe = true;
    }
    else
    {
        image_index = 3;
        moveSpeed += 1;
        
        with (o39_tensionGoal)
        {
            safe = false;
            
            if (shrink > 0.2)
                shrink -= 0.2;
        }
        
        misses += 1;
        
        if (misses == 3)
        {
            muteBGM();
            scrSfx(o39__Game.soundKillerGrabs, 50);
            scr39_SplitString(scrString("caught_by_killer"));
            o39__Game.state = o39__Game.STATE_TENSION_TRANSITION;
            o39__Game.substate = 0;
            o39__Game.tensionState = 2;
            o39__Game.miscCount = 120;
            
            with (o39_tensionBar)
                instance_destroy();
            
            with (o39_tensionGoal)
                instance_destroy();
            
            with (o39_tensionKiller)
            {
                state = 3;
                var tensionHand = instance_create(x - 16, y - 24, o39_tensionHand);
                
                if (verify(tensionHand) && global.cheatID == 1)
                    tensionHand.sprite_index = s39_tensionHandAlt;
            }
            
            if (o39__Game.deaths < 99)
                o39__Game.deaths += 1;
            
            scrSaveGame(0);
            instance_destroy();
            exit;
        }
    }
    
    state = 2;
    miscCount = 30;
}
else if (state == 2)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        state = 0;
        image_index = 0;
        
        if (faceLeft)
        {
            hspeed = -moveSpeed;
            
            with (o39_tensionGoal)
            {
                safe = true;
                x = (camera_get_view_x(view_get_camera(0)) + 192) - rand(48, 96);
            }
        }
        else
        {
            hspeed = moveSpeed;
            
            with (o39_tensionGoal)
            {
                safe = true;
                x = camera_get_view_x(view_get_camera(0)) + 192 + rand(48, 96);
            }
        }
        
        if (tensionTimer > 0)
        {
            tensionTimer -= 1;
            
            if (tensionTimer == 4)
                moveSpeed += 1;
            
            with (o39_tensionGoal)
            {
                if (shrink > 0.2)
                    shrink -= 0.1;
                else if (shrink < 0.2)
                    shrink = 0.2;
            }
        }
        else
        {
            scrBGM(bgm39_stingWin, false);
            o39__Game.bgmCurr = -4;
            o39__Game.bgmState = 1;
            scr39_SplitString(scrString("you_survived"));
            
            with (o39__Game)
            {
                state = STATE_TENSION_TRANSITION;
                substate = 0;
                tensionState = 1;
                
                if (escapes == 0)
                    scrWin(global.GARDEN_WIN);
                
                escapes += 1;
                
                if (currRoom == ROOM_LIVING_ROOM)
                    hidCurtains = 1;
                else if (currRoom == ROOM_BEDROOM)
                    hidBedPlant = 1;
                else if (currRoom == ROOM_LOUNGE)
                    hidLoungePlant = 1;
                else if (currRoom == ROOM_PLAYROOM)
                    hidToyBear = 1;
                
                if (roomHasVisited[currRoom] > 0)
                    scrSaveGame(0);
            }
            
            with (o39_tensionBar)
                instance_destroy();
            
            with (o39_tensionGoal)
                instance_destroy();
            
            with (o39_tensionKiller)
                state = 4;
            
            instance_destroy();
            exit;
        }
    }
}
