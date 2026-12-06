function scr45_GameOver()
{
    var _proceed = false;
    var _gameOver = false;
    var _trueGameOver = false;
    
    if (missionStatus.octavio.captured && missionStatus.engle.captured && missionStatus.guin.captured && missionStatus.huxley.captured)
        _trueGameOver = true;
    
    bgmQued = -1;
    tBgm = -1;
    
    if (miscCount > 0)
    {
        miscCount--;
        
        if (miscCount == 190)
            scrBGM(bgm45_stingLose, false);
        
        if (miscCount == 90)
            scrSfx(soundMissionFail, 80, false, false);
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
            _proceed = true;
        }
    }
    
    if (!_proceed)
        exit;
    
    bgmTrig = false;
    
    if (room == rm45_CyberOwls && !_trueGameOver)
    {
        with (o45__EnemyRoad)
            instance_destroy();
        
        with (o45__EnemyShot)
        {
            if (object_index != o45_eFireBlock && object_index != o45_eFireBlockDrop)
                instance_destroy();
        }
        
        if (currWorld == 1)
        {
            instance_activate_object(o45_aDumpsterTop);
            
            with (o45_aDumpsterTop)
                instance_destroy();
        }
        
        with (o45__EnemyGeneric)
            instance_destroy();
        
        with (o45__EnemyMoveable)
        {
            x = xstart;
            y = ystart;
            event_perform(ev_create, 0);
            visible = true;
        }
        
        with (o45__EnemySpot)
        {
            x = xstart;
            y = ystart;
            event_perform(ev_create, 0);
            visible = true;
        }
        
        with (o45__EnemyTop)
        {
            if (object_index != o45_eHawk && object_index != o45_guin_AsimovTop)
                instance_destroy();
        }
        
        with (o45__pHux)
        {
            x = xstart;
            y = ystart;
            event_perform(ev_create, 0);
            visible = true;
            hux_intro = -1;
        }
        
        with (o45__pEngle)
        {
            x = xstart;
            y = ystart;
            event_perform(ev_create, 0);
            visible = true;
            sprite_index = s45_pEngleStand;
            eng_intro = -1;
        }
        
        with (o45__pCrosshair)
        {
            x = xstart;
            y = ystart;
            event_perform(ev_create, 0);
            visible = true;
        }
        
        with (o45__pTop)
        {
            x = xstart;
            y = ystart;
            event_perform(ev_create, 0);
            visible = true;
            gui_intro = -1;
            respawn_x = x;
            respawn_y = y;
            respawn_view_x = (x div other.screenWidth) * other.screenWidth;
            respawn_view_y = (y div other.screenHeight) * other.screenHeight;
        }
        
        with (o45__pAsimov)
        {
            x = xstart_original;
            y = ystart_original;
            event_perform(ev_create, 0);
            visible = true;
            aes_intro = -1;
        }
        
        with (o45_aForklift)
        {
            x = xstart;
            y = ystart;
            event_perform(ev_create, 0);
            visible = true;
        }
        
        with (o45_eJetpacker)
            instance_destroy();
        
        with (o45_as_ElevatorRoom)
            instance_destroy();
        
        instance_activate_object(o45_entityRespawn);
        
        with (o45_entityRespawn)
            spawnFully = true;
        
        with (o45_rescueController)
            instance_destroy();
        
        set_view(384, 224);
        view_Ymax = room_height;
        scrDeactivateOutsideView(0, 0);
        tile_layer_delete(900);
        scrActivateRegion(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), 384, 216, true);
        
        if (currWorld == 1)
        {
            missionStatus.octavio.captured = true;
            missionStatus.octavio.failed = true;
            score_45[0] = 0;
        }
        else if (currWorld == 2)
        {
            missionStatus.engle.captured = true;
            missionStatus.engle.failed = true;
            score_45[1] = 0;
        }
        else if (currWorld == 3)
        {
            missionStatus.guin.captured = true;
            missionStatus.guin.failed = true;
            score_45[2] = 0;
        }
        else if (currWorld == 4)
        {
            missionStatus.huxley.captured = true;
            missionStatus.huxley.failed = true;
            score_45[3] = 0;
        }
        
        instance_activate_object(o45_MapNode);
        
        if (currWorld != 5)
        {
            with (o45_MapNode)
            {
                if (num != other.sel)
                {
                    active = false;
                }
                else if ((num == 0 && o45__Game.missionStatus.octavio.captured) || (num == 1 && o45__Game.missionStatus.engle.captured) || (num == 2 && o45__Game.missionStatus.guin.captured) || (num == 3 && o45__Game.missionStatus.huxley.captured))
                {
                    won = -1;
                    active = true;
                }
            }
        }
        else
        {
            instance_activate_object(o45_rescueEntity);
            
            switch (charSelected)
            {
                case 0:
                    missionStatus.octavio.captured = true;
                    
                    with (o45_MapNode)
                    {
                        if (num == 0)
                            won = -1;
                    }
                    
                    break;
                
                case 1:
                    missionStatus.engle.captured = true;
                    
                    with (o45_MapNode)
                    {
                        if (num == 1)
                            won = -1;
                    }
                    
                    break;
                
                case 2:
                    missionStatus.guin.captured = true;
                    
                    with (o45_MapNode)
                    {
                        if (num == 2)
                            won = -1;
                    }
                    
                    break;
                
                case 3:
                    missionStatus.huxley.captured = true;
                    
                    with (o45_MapNode)
                    {
                        if (num == 3)
                            won = -1;
                    }
                    
                    break;
            }
            
            with (o45_rescueEntity)
                instance_destroy();
        }
        
        currItem = 0;
        nextItem = 1;
        tranqs = 3;
        bullets = 3;
        grenades = 0;
        stunNades = 0;
        cardRed = 0;
        cardGreen = 0;
        cardBlue = 0;
        spotlightsOn = true;
        currWorld = 0;
        state = 0;
        substate = GAMESUBST_MAP_NAV;
        modeTransition = -352;
        
        if (missionStatus.octavio.captured && missionStatus.engle.captured && missionStatus.guin.captured && missionStatus.huxley.captured)
            _gameOver = true;
    }
    else
    {
        _gameOver = true;
    }
    
    if (_gameOver)
    {
        scrBGM(bgm45_lose);
        scrSaveGame(0);
        global.currCutscene = UnknownEnum.Value_7;
        instance_create(0, 0, oCutsceneControl);
    }
}

enum UnknownEnum
{
    Value_7 = 7
}
