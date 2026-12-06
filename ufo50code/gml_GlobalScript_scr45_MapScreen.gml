function scr45_MapScreen()
{
    var _soundTextOwl = soundTextOwl;
    
    if (substate == GAMESUBST_PROLOGUE_1)
    {
        with (o45_mapWells)
            visible = true;
        
        if (!instance_exists(oTextBox))
        {
            with (scrDrawTextBoxString(0, 148, 372, 68, -1000, "base_prologue_1"))
            {
                soundText = _soundTextOwl;
                drawBorder = false;
            }
            
            substate++;
        }
    }
    else if (substate == GAMESUBST_PROLOGUE_2)
    {
        if (!instance_exists(oTextBox))
        {
            with (scrDrawTextBoxString(0, 148, 372, 68, -1000, "base_prologue_2"))
            {
                soundText = _soundTextOwl;
                drawBorder = false;
            }
            
            substate++;
        }
    }
    else if (substate == GAMESUBST_PROLOGUE_3)
    {
        if (!instance_exists(oTextBox))
        {
            with (scrDrawTextBoxString(0, 148, 372, 68, -1000, "base_prologue_3"))
            {
                soundText = _soundTextOwl;
                drawBorder = false;
            }
            
            substate = GAMESUBST_RETURN_TO_MAP;
        }
    }
    else if (substate == GAMESUBST_RETURN_TO_MAP)
    {
        currWorld = 0;
        
        if (modeTransition != 0)
        {
            modeTransition = approach(modeTransition, 0, 16);
            exit;
        }
        
        if (!instance_exists(oTextBox))
        {
            with (o45_mapWells)
                visible = false;
            
            var _wonLevels = missionStatus.get_finished_count();
            
            if (_wonLevels < 4)
            {
                if (_wonLevels == 1)
                {
                    with (scrDrawTextBoxString(0, 148, 372, 68, -1000, "base_debrief_1"))
                    {
                        soundText = _soundTextOwl;
                        drawBorder = false;
                    }
                }
                
                if (_wonLevels == 2)
                {
                    with (scrDrawTextBoxString(0, 148, 372, 68, -1000, "base_debrief_2"))
                    {
                        soundText = _soundTextOwl;
                        drawBorder = false;
                    }
                }
                
                if (_wonLevels == 3)
                {
                    with (scrDrawTextBoxString(0, 148, 372, 68, -1000, "base_debrief_3"))
                    {
                        soundText = _soundTextOwl;
                        drawBorder = false;
                    }
                }
                
                substate = GAMESUBST_WAIT_FOR_TEXTBOX;
                miscCount = 20;
            }
            else if (_wonLevels == 4)
            {
                with (o45_mapWells)
                    visible = true;
                
                if (scene == 0)
                {
                    scene++;
                    
                    with (scrDrawTextBoxString(0, 148, 372, 68, -1000, "base_debrief_final_1"))
                    {
                        soundText = _soundTextOwl;
                        drawBorder = false;
                    }
                }
                else if (scene == 1)
                {
                    scene++;
                    
                    with (scrDrawTextBoxString(0, 148, 372, 68, -1000, "base_debrief_final_2"))
                    {
                        soundText = _soundTextOwl;
                        drawBorder = false;
                    }
                }
                else if (scene == 2)
                {
                    scene++;
                    
                    with (scrDrawTextBoxString(0, 148, 372, 68, -1000, "base_debrief_final_3"))
                    {
                        soundText = _soundTextOwl;
                        drawBorder = false;
                    }
                }
                else if (scene == 3)
                {
                    scene++;
                    
                    with (scrDrawTextBoxString(0, 148, 372, 68, -1000, "base_debrief_final_4"))
                    {
                        soundText = _soundTextOwl;
                        drawBorder = false;
                    }
                }
                else
                {
                    substate = GAMESUBST_HALFTIME;
                    
                    with (o45_mapWells)
                        visible = true;
                    
                    with (o45_mapAsimoff)
                        visible = true;
                    
                    with (o45_mapEngle)
                        visible = true;
                    
                    with (o45_mapGuin)
                        visible = true;
                    
                    with (o45_mapHuxley)
                        visible = true;
                    
                    exit;
                }
            }
            
            var _node_selected = false;
            
            with (o45_MapNode)
            {
                active = false;
                
                if (num == o45__Game.missionStatus.get_lowest_finished())
                {
                    active = true;
                    o45__Game.sel = num;
                }
            }
            
            with (o45_mapAsimoff)
                image_index = 0;
            
            with (o45_mapEngle)
                image_index = 0;
            
            with (o45_mapGuin)
                image_index = 0;
            
            with (o45_mapHuxley)
                image_index = 0;
        }
    }
    else if (substate == GAMESUBST_WAIT_FOR_TEXTBOX)
    {
        if (!instance_exists(oTextBox))
            substate = GAMESUBST_MAP_NAV;
    }
    else if (substate == GAMESUBST_MAP_NAV)
    {
        if (!bgmTrig)
        {
            scrBGM(bgm45_stageSelect);
            bgmTrig = true;
        }
        
        if (modeTransition != 0)
        {
            modeTransition = approach(modeTransition, 0, 16);
            exit;
        }
        
        scr45_MapNav();
    }
    
    if ((substate == 1100 || substate == 1101) || (substate == 1200 || substate == 1201) || (substate == 1300 || substate == 1301) || (substate == 1400 || substate == 1401))
    {
        if (!instance_exists(oTextBox))
        {
            with (o45_mapWells)
                visible = true;
            
            var _string = "";
            
            switch (substate)
            {
                case 1100:
                    _string = "octavio_brief_1";
                    break;
                
                case 1101:
                    _string = "octavio_brief_2";
                    break;
                
                case 1200:
                    _string = "engle_brief_1";
                    break;
                
                case 1201:
                    _string = "engle_brief_2";
                    break;
                
                case 1300:
                    _string = "guin_brief_1";
                    break;
                
                case 1301:
                    _string = "guin_brief_2";
                    break;
                
                case 1400:
                    _string = "huxley_brief_1";
                    break;
                
                case 1401:
                    _string = "huxley_brief_2";
                    break;
            }
            
            with (scrDrawTextBoxString(0, 148, 372, 68, -1000, _string))
                drawBorder = false;
            
            substate++;
        }
    }
    
    if (substate == 1102 || substate == 1202 || substate == 1302 || substate == 1402)
    {
        if (!instance_exists(oTextBox))
        {
            with (scrDrawTextBoxString(0, 148, 312, 64, -1000, "mission_confirm"))
            {
                soundNavi = o45__Game.soundMapYesNo;
                soundYes = o45__Game.soundMapConfirm;
                drawBorder = false;
                yesNo = true;
                yesNoSel = 0;
                callerID = other.id;
                yesNoPosX = (camera_get_view_x(view_get_camera(0)) + 384) - 8;
                yesNoPosY = camera_get_view_y(view_get_camera(0)) + 164;
            }
            
            yesNoWaiting = true;
            substate++;
        }
    }
    
    if (substate == 1103 || substate == 1203 || substate == 1303 || substate == 1403)
    {
        if (!instance_exists(oTextBox))
        {
            if (yesNoWaiting && yesNo != -1)
            {
                if (yesNo == 0)
                {
                    substate += 1;
                }
                else
                {
                    substate = GAMESUBST_MAP_NAV;
                    
                    with (o45_mapWells)
                        visible = false;
                }
                
                yesNo = -1;
            }
        }
    }
    else if (substate == 1104 || substate == 1204 || substate == 1304 || substate == 1404 || substate == 1504)
    {
        muteBGM();
        bgmTrig = false;
        
        if (!instance_exists(oTextBox))
        {
            modeTransition = approach(modeTransition, 1536, 16);
            
            if (modeTransition == 1536)
            {
                if (substate == 1504)
                    scr45_MissionStart(-1);
                else
                    scr45_MissionStart((substate - 1000) div 100);
            }
        }
    }
    else if (substate == 1500 || substate == 1501 || substate == 1502 || substate == 1503)
    {
        scr45_RescueConfirm();
    }
    else if (substate == GAMESUBST_HALFTIME)
    {
        if (!instance_exists(oTextBox))
        {
            modeTransition = approach(modeTransition, 1536, 16);
            
            if (modeTransition == 1536)
            {
                global.currCutscene = UnknownEnum.Value_6;
                spotlightsOn = true;
                hpMax = 2;
                hp = hpMax;
                instance_create(0, 0, oCutsceneControl);
            }
        }
    }
}

enum UnknownEnum
{
    Value_6 = 6
}
