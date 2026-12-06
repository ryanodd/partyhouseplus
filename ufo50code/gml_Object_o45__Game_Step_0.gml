if (instance_exists(oCutsceneControl))
    exit;

if (buttonDelay > 0)
    buttonDelay--;

if (tBgm != -1)
{
    if (tBgm-- <= 0)
    {
        scrBGM(bgmQued);
        bgmQued = -1;
        tBgm = -1;
    }
}

if (state == GAMESTATE_GAME_OVER)
{
    scr45_GameOver();
}
else if (state == GAMESTATE_MAP_SCREEN)
{
    if (global.cheatID == 1)
    {
        charSelected = sel;
        o45__Game.deaths += 1;
        o45__Game.missionStatus.octavio.failed = true;
        o45__Game.missionStatus.octavio.captured = true;
        o45__Game.missionStatus.engle.failed = true;
        o45__Game.missionStatus.engle.captured = true;
        o45__Game.missionStatus.guin.failed = true;
        o45__Game.missionStatus.guin.captured = true;
        o45__Game.missionStatus.huxley.failed = true;
        o45__Game.missionStatus.huxley.captured = true;
        sel = (charSelected + 1) % 4;
        scr45_MissionStart(-1);
        modeTransition = 384;
    }
    else if (global.cheatID == 2)
    {
        instance_destroy(oTextBox);
        global.currCutscene = UnknownEnum.Value_6;
        instance_create(0, 0, oCutsceneControl);
    }
    else
    {
        scr45_MapScreen();
    }
}
else if (state == 31)
{
    scr45_GuinViewShift();
}
else
{
    scr45_AntarcticaTransitions();
}

if (state == 2)
{
    if (!instance_exists(o45_eCommando) && !instance_exists(o45_eSki))
    {
        with (o45__pEngle)
        {
            if (eng_intro >= 150)
                other.timer += 1;
        }
    }
    else
    {
        timer = ((timer div 120) * 120) + 1;
    }
    
    if (room == rm45_CyberOwls2)
        scr45_EngleStage2();
    else
        scr45_EngleStage1();
}

if (state == 4)
{
    with (o45__pHux)
    {
        if (hux_intro >= 150 && !instance_exists(oTextBox))
            other.timer += 1;
    }
    
    if (room == rm45_CyberOwls2)
    {
        if ((timer % 20) == 0)
        {
            var obj = instance_create(camera_get_view_x(view_get_camera(0)) + 384 + 64, camera_get_view_y(view_get_camera(0)) + 64 + (rand(0, 10) * 16), o45_ColdFloor4);
            obj.type = 1;
        }
    }
    
    if ((timer % 20) == 0)
    {
        if (instance_exists(o45_ShmupBlack))
        {
            if (timerBlack < 32)
            {
                for (var i = 0; i < 32; i++)
                {
                    var obj = instance_create(camera_get_view_x(view_get_camera(0)) + screenWidth + 64, camera_get_view_y(view_get_camera(0)) + 16 + (24 * i), o45_ShmupLight);
                    obj.direction -= timerBlack;
                }
                
                timerBlack += 2;
            }
        }
        else
        {
            with (o45__pHux)
                alarm[1] = -1;
        }
    }
    
    if (room == rm45_CyberOwls2)
    {
        switch (timer / 120)
        {
            case 2:
                for (var i = 0; i < 6; i++)
                {
                    with (instance_create(camera_get_view_x(view_get_camera(0)) + screenWidth + 64 + (48 * i), camera_get_view_y(view_get_camera(0)) + 64, o45_eDrone))
                    {
                        mode = 1;
                        
                        if ((i % 2) == 1)
                            sprite_index = s45_eDroneRed;
                    }
                }
                
                break;
            
            case 6:
                var obj = instance_create(camera_get_view_x(view_get_camera(0)) + screenWidth + 64, camera_get_view_y(view_get_camera(0)) + 128, o45_eNuke);
                obj.mode = 1;
                break;
        }
    }
    else
    {
        scr45_HuxleyStage1();
    }
}

if (state == 100)
{
    scrGetInput(0);
    
    if (miscCount > 0)
    {
        miscCount -= 1;
        
        if (miscCount == 159)
            scrBGM(bgm45_stingWin, false);
        
        if (miscCount == 90)
            scrSfx(soundMissionClear, 80, false, false);
    }
    else if (miscCount <= 0)
    {
        if (miscCount == 0 && modeTransition == 0)
        {
            modeTransition = -768;
            miscCount = -1;
        }
        else if (miscCount == -1 && modeTransition == 0)
        {
            bgmTrig = false;
            
            if (instance_exists(o45_rescueController))
            {
                with (o45_rescueController)
                    instance_destroy();
                
                with (o45_rescueEntity)
                    instance_destroy();
            }
            else
            {
                missionsWon += 1;
            }
            
            if (global.cheatID != 1)
                set_view(384, 224);
            
            scrDeactivateOutsideView(0, 0);
            
            if (currWorld == 1)
            {
                missionStatus.octavio.won = true;
                
                if (score_45[0] > best_45[0])
                    best_45[0] = score_45[0];
                
                global.gv45_stage = 0;
                scrSaveGame(0);
            }
            else if (currWorld == 2)
            {
                missionStatus.engle.won = true;
                
                if (score_45[1] > best_45[1])
                    best_45[1] = score_45[1];
                
                global.gv45_stage = 1;
                scrSaveGame(0);
            }
            else if (currWorld == 3)
            {
                missionStatus.guin.won = true;
                
                if (score_45[2] > best_45[2])
                    best_45[2] = score_45[2];
                
                global.gv45_stage = 2;
                scrSaveGame(0);
            }
            else if (currWorld == 4)
            {
                missionStatus.huxley.won = true;
                
                if (score_45[3] > best_45[3])
                    best_45[3] = score_45[3];
                
                global.gv45_stage = 3;
                scrSaveGame(0);
            }
            
            with (o45_MapNode)
            {
                if (num == 0)
                    won = o45__Game.missionStatus.octavio.captured ? -1 : o45__Game.missionStatus.octavio.won;
                else if (num == 1)
                    won = o45__Game.missionStatus.engle.captured ? -1 : o45__Game.missionStatus.engle.won;
                else if (num == 2)
                    won = o45__Game.missionStatus.guin.captured ? -1 : o45__Game.missionStatus.guin.won;
                else if (num == 3)
                    won = o45__Game.missionStatus.huxley.captured ? -1 : o45__Game.missionStatus.huxley.won;
            }
            
            state = GAMESTATE_MAP_SCREEN;
            
            if (currWorld != 5 || o45__Game.missionStatus.get_finished_count() == 4)
            {
                substate = GAMESUBST_RETURN_TO_MAP;
                sel = 0;
            }
            else
            {
                currWorld = 0;
                substate = 1000;
                miscCount = 20;
            }
            
            modeTransition = -352;
        }
    }
}
else if (state == 101 || state == 102)
{
    if (miscCount > 0)
    {
        miscCount--;
    }
    else
    {
        switch (state)
        {
            case 101:
                state = 35;
                break;
            
            case 102:
                state = 36;
                break;
        }
    }
}
else if (state == 103)
{
    scrGetInput(0);
    
    if (miscCount > 0)
    {
        miscCount--;
        
        if (miscCount == 159)
            scrBGM(bgm45_stingWin, false);
        
        if (miscCount == 90)
            scrSfx(soundMissionClear, 80, false, false);
    }
    else if (miscCount <= 0)
    {
        scrBGM(bgm45_stageSelect);
        
        if (o45__Game.deaths == 0)
            scrWin(global.CHERRY_WIN);
        else
            scrWin(global.GOLD_WIN);
        
        state = 37;
    }
}

enum UnknownEnum
{
    Value_6 = 6
}
