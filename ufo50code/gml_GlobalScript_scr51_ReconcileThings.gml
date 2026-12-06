function scr51_ReconcileThings()
{
    scrSaveGame(0);
    
    with (o51_DoorUnlocked)
    {
        if (saveState[0] == 1)
            instance_destroy();
    }
    
    with (o51_DoorLocked)
    {
        if (saveState[0] == 1)
            instance_destroy();
    }
    
    with (o51_DoorUnlockedAbove)
    {
        if (saveState[0] == 1)
            instance_destroy();
    }
    
    with (o51_DoorLockedAbove)
    {
        if (saveState[0] == 1)
            instance_destroy();
    }
    
    with (o51_ShowerDoorLeft)
    {
        if (saveState[0] == 1)
        {
            var _warp = instance_create(x, y + 48, o51_Warp);
            
            with (_warp)
                forceDir = 180;
            
            instance_destroy();
        }
    }
    
    with (o51_ShowerDoorUp)
    {
        if (saveState[0] == 1)
        {
            var _warp = instance_create(x, ystart, o51_Warp);
            
            with (_warp)
                forceDir = 90;
            
            instance_destroy();
        }
    }
    
    with (o51_DoorLockedRight)
    {
        if (saveState[0] == 1)
        {
            var _warp = instance_create(x, y + 48, o51_Warp);
            
            with (_warp)
                forceDir = 0;
            
            instance_destroy();
        }
    }
    
    with (o51_DoorUnlockedLeft)
    {
        if (saveState[0] == 1)
        {
            var _warp = instance_create(x, y + 48, o51_Warp);
            
            with (_warp)
                forceDir = 180;
            
            instance_destroy();
        }
    }
    
    with (o51_Box_Smolski)
    {
        var _smolskiOnScreen = false;
        
        with (o51_GerrySmolski)
        {
            if (scrOnScreen())
                _smolskiOnScreen = true;
        }
        
        if (saveState[0] >= 3 && saveState[1] <= 3 && !_smolskiOnScreen && !instance_exists(o51_PirateShip))
        {
            with (o51_GerrySmolski)
                instance_destroy();
            
            with (o51_BobySmolski)
                instance_destroy();
            
            instance_create(1040, 3536, o51_PirateShip);
        }
        
        with (o51_PirateShip)
        {
            if (!scrOnScreen() && other.saveState[1] == 1)
            {
                other.saveState[1] = 2;
                x = 1056;
            }
            else if (other.saveState[1] == 2 || other.saveState[1] == 3)
            {
                x = 1056;
            }
            else if (other.saveState[1] == 4)
            {
                instance_destroy();
            }
        }
    }
    
    with (o51_Box_BoardGame)
    {
        if (saveState[0] >= 1 && !instance_exists(o51_BoardGame))
            instance_create(832, 3496, o51_BoardGame);
    }
    
    with (o51_Box_LXStar)
    {
        if (saveState[0] >= 1 && saveState[1] == 0 && !instance_exists(o51_LXStar))
            instance_create(x + 16, y + 16, o51_LXStar);
    }
    
    with (o51_HobartZang)
    {
        if (verify(o51_Game) && o51_Game.areaID == o51_Game.AREA_CLOSET && saveState[1] == 0)
            saveState[1] = 1;
        
        if (saveState[1] == 0)
        {
            with (o51_Box_Fallen)
                instance_destroy();
            
            with (o51_Box_Fallen2)
                instance_destroy();
            
            with (o51_Dolley)
                instance_destroy();
            
            with (o51_OldGameFallen)
                instance_destroy();
            
            instance_destroy();
        }
        else if (saveState[0] == 2)
        {
            with (o51_Box_Fallen)
                instance_destroy();
            
            with (o51_Box_Fallen2)
                instance_destroy();
            
            with (o51_Dolley)
                instance_destroy();
            
            with (o51_OldGameFallen)
                instance_destroy();
            
            if (verify(o51_Player) && o51_Player.saveState[1] == 0)
                instance_create(x, y, o51_Keys);
            
            instance_destroy();
        }
    }
    
    with (o51_StepStool)
    {
        if (saveState[0] == 2)
        {
            if (!instance_exists(o51_BenediktChun))
                instance_create(x, y, o51_BenediktChun);
        }
        
        if (saveState[0] >= 2)
        {
            with (o51_BoardGameRulebook)
            {
                if (x < 2000)
                    instance_destroy();
            }
        }
        
        if (saveState[0] >= 3)
        {
            with (o51_BenediktChun)
                instance_destroy();
        }
    }
    
    with (o51_Player)
    {
        if (saveState[2] >= 4)
        {
            with (o51_BenediktChunWorking)
            {
                x = 3904;
                y = 1856;
                fixedDir = 0;
                dir = 0;
                
                if (saveState[0] < 2)
                    saveState[0] = 2;
            }
        }
    }
    
    with (o51_Dumpster)
    {
        if (saveState[0] >= 2 && verify(o51_Player) && o51_Player.saveState[1] == 1 && !instance_exists(o51_LX2Broken))
            instance_create(1328, 3472, o51_LX2Broken);
    }
    
    with (o51_HueBaker)
    {
        if (saveState[0] >= 1 && !instance_exists(o51_LX2))
        {
            instance_create(1120, 2624, o51_LX2);
            
            with (o51_Schematic)
                instance_destroy();
        }
    }
    
    if (verify(o51_Player) && o51_Player.saveState[1] >= 5)
    {
        with (o51_LX2)
            saveState[0] = 3;
    }
    
    with (o51_Cartoon)
    {
        if (saveState[0] == 1)
            instance_destroy();
    }
    
    with (o51_Player)
    {
        if (saveState[0] == 1 && saveState[1] == 5 && saveState[2] == 8)
        {
            if (!instance_exists(o51_Binder))
                instance_create(1288, 3200, o51_Binder);
            
            with (o51_Binder)
            {
                image_index = 1;
                saveState[0] = 3;
            }
            
            with (o51_FilingCabinet2)
                saveState[0] = 0;
            
            with (o51_TrashCanKarla)
                saveState[0] = 0;
            
            with (o51_KarlaJay)
                instance_destroy();
            
            var _oldStacks = instance_position(1528, 3208, o51_PaperStacks);
            
            with (_oldStacks)
                instance_destroy();
            
            if (!instance_exists(o51_SmallerPaperStack))
                instance_create(1520, 3184, o51_SmallerPaperStack);
        }
        else
        {
            with (o51_Binder)
            {
                if (saveState[0] == 2 && !instance_exists(o51_KarlaJay))
                {
                    with (o51_FilingCabinet2)
                        saveState[0] = 0;
                    
                    with (o51_TrashCanKarla)
                        saveState[0] = 0;
                    
                    instance_destroy();
                }
            }
        }
    }
    
    with (o51_WaterBottle)
    {
        if (saveState[1] == 1 && verify(o51_Game) && o51_Game.areaID != o51_Game.AREA_GYM && o51_Game.areaID != o51_Game.AREA_HALLWAY_2 && o51_Game.areaID != o51_Game.AREA_BATHROOM && o51_Game.areaID != o51_Game.AREA_MAIN_OFFICES)
        {
            with (o51_ShowerDoorLeft)
                saveState[0] = 1;
            
            with (o51_ShowerDoorUp)
                saveState[0] = 1;
            
            with (o51_ValPace)
                saveState[1] = 1;
            
            with (o51_LX3_Val)
                saveState[0] = 1;
            
            with (o51_HeadBand)
                instance_destroy();
            
            x = 3168;
            y = 2464;
        }
    }
    
    with (o51_EsterMac)
    {
        if (scrOnScreen())
            saveState[1] = 1;
        
        if (saveState[1] == 1 && o51_Game.areaID != o51_Game.AREA_KITCHEN && o51_Game.areaID != o51_Game.AREA_HALLWAY_1)
            saveState[1] = 2;
        
        if (saveState[1] == 2)
        {
            instance_create(2512, 2176, o51_EsterMacWorking);
            
            with (o51_LX3Image)
            {
                if (num == 1)
                    image_index = 2;
                
                if (num == 2)
                    image_index = 3;
            }
            
            with (o51_LX3_Ester1)
                saveState[0] = 1;
            
            instance_destroy();
        }
    }
    
    with (o51_EggCarton)
    {
        var _hasSecondDisk = false;
        
        with (o51_Player)
        {
            if (saveState[1] == 5)
                _hasSecondDisk = true;
        }
        
        if (!instance_exists(o51_EsterMac) && _hasSecondDisk)
            saveState[0] = 2;
        
        if (saveState[0] == 2 && !instance_exists(o51_Locust))
        {
            var _loc = instance_create(1712, 3232, o51_Locust);
            
            with (_loc)
                num = 0;
            
            _loc = instance_create(1744, 3200, o51_Locust);
            
            with (_loc)
                num = 1;
            
            _loc = instance_create(1808, 3168, o51_Locust);
            
            with (_loc)
                num = 2;
            
            _loc = instance_create(1824, 3248, o51_Locust);
            
            with (_loc)
                num = 3;
            
            _loc = instance_create(1952, 3264, o51_Locust);
            
            with (_loc)
                num = 4;
            
            _loc = instance_create(1872, 3152, o51_Locust);
            
            with (_loc)
                num = 5;
        }
    }
    
    with (o51_BathroomStall)
    {
        if (scrOnScreen())
            saveState[1] = 1;
        
        if (saveState[1] == 1 && verify(o51_Game) && o51_Game.areaID != o51_Game.AREA_BATHROOM && o51_Game.areaID != o51_Game.AREA_HALLWAY_2)
            saveState[0] = 1;
        
        if (saveState[0] == 1)
        {
            with (o51_JoyAkebi)
            {
                if (!visible)
                {
                    visible = true;
                    wanders = true;
                    x = 3264;
                    y = 2192;
                }
            }
        }
    }
    
    with (o51_Player)
    {
        if (saveState[2] >= 3)
        {
            with (o51_JoyAkebi)
                instance_destroy();
        }
    }
    
    with (o51_ShaynNorth)
    {
        if (saveState[0] >= 5)
        {
            x = 2512;
            y = 2048;
            dir = 180;
            fixedDir = 180;
            
            with (o51_LX3_North)
                saveState[0] = 1;
        }
    }
    
    with (o51_Toilet)
    {
        if (saveState[0] >= 1 && !instance_exists(o51_FloodTop))
            instance_create(800, 3456, o51_FloodTop);
        
        if (verify(o51_FloodTop))
        {
            var _floodLevel = min(saveState[0] - 1, 6);
            o51_FloodTop.y = 3456 - (16 * _floodLevel);
            
            if (_floodLevel >= 4)
                o51_FloodTop.image_index = 1;
            
            if (_floodLevel >= 1)
            {
                with (o51_Box_BoardGame)
                    instance_destroy();
            }
            
            if (_floodLevel >= 0)
            {
                with (o51_StrayPapers)
                    instance_destroy();
            }
            
            if (_floodLevel >= 0)
            {
                with (o51_Puddle)
                    instance_destroy();
            }
            
            if (_floodLevel >= 1)
            {
                with (o51_PirateShip)
                    y = 3520;
            }
            
            if (_floodLevel >= 2)
            {
                with (o51_PirateShip)
                    instance_destroy();
            }
            
            if (_floodLevel >= 1)
            {
                with (o51_Box_TaxForms)
                    instance_destroy();
            }
            
            if (_floodLevel >= 0)
            {
                with (o51_CatsEyes)
                    instance_destroy();
            }
            
            if (_floodLevel >= 2)
            {
                with (o51_LX1)
                    instance_destroy();
            }
            
            if (_floodLevel >= 1)
            {
                with (o51_Box_LXStar)
                    instance_destroy();
            }
            
            if (_floodLevel >= 1)
            {
                with (o51_Box_Disk)
                    instance_destroy();
            }
            
            if (_floodLevel >= 1)
            {
                with (o51_Box_Smolski)
                {
                    x = -32;
                    y = -32;
                }
            }
            
            if (_floodLevel >= 4)
            {
                with (o51_PaperFlower)
                    instance_destroy();
            }
            
            if (_floodLevel >= 3)
            {
                with (o51_UtilityShelf)
                    instance_destroy();
            }
            
            if (_floodLevel >= 6)
            {
                with (o51_Grate)
                {
                    with (instance_place(x, y, o51_Warp))
                        instance_destroy();
                    
                    instance_destroy();
                }
            }
            
            if (_floodLevel >= 1)
            {
                with (o51_DoorLockedRight)
                    instance_destroy();
            }
            
            if (_floodLevel >= 1)
            {
                with (o51_DoorUnlockedLeft)
                    instance_destroy();
            }
            
            if (_floodLevel >= 2)
            {
                with (o51_BoardGame)
                    instance_destroy();
            }
            
            if (_floodLevel >= 0)
            {
                with (o51_LXStar)
                    instance_destroy();
            }
            
            if (_floodLevel >= 1)
            {
                with (obj_floor)
                {
                    if (instance_place(x, y, o51_FloodTop) || instance_place(x, y, o51_FloodBottom))
                        instance_destroy();
                }
                
                with (o51_MetalDoor)
                    isSolid = false;
                
                with (o51_FloodTop)
                {
                    instance_create(x - 16, y + 80, obj_floor);
                    instance_create(x + 0, y + 64, obj_floor);
                    instance_create(x + 16, y + 48, obj_floor);
                    instance_create(x + 32, y + 32, obj_floor);
                    instance_create(x + 48, y + 16, obj_floor);
                    instance_create(x + 64, y + 0, obj_floor);
                    instance_create(x + 80, y + 0, obj_floor);
                    instance_create(x + 96, y + 0, obj_floor);
                    instance_create(x + 112, y - 16, obj_floor);
                    instance_create(x + 144, y + 0, obj_floor);
                    instance_create(x + 144, y + (16 * !image_index), obj_floor);
                    instance_create(x + 160, y + (16 * !image_index), obj_floor);
                    instance_create(x + 176, y + (16 * !image_index), obj_floor);
                    instance_create(x + 192, y + 0, obj_floor);
                    instance_create(x + 208, y + 0, obj_floor);
                    instance_create(x + 224, y + 0, obj_floor);
                    instance_create(x + 240, y + 0, obj_floor);
                    instance_create(x + 256, y + 16, obj_floor);
                    instance_create(x + 272, y + 32, obj_floor);
                    instance_create(x + 288, y + 48, obj_floor);
                    instance_create(x + 304, y + 64, obj_floor);
                    instance_create(x + 320, y + 80, obj_floor);
                    
                    if (_floodLevel == 1)
                    {
                        instance_create(x + 64, y + 32, obj_floor);
                        instance_create(x + 80, y + 32, obj_floor);
                        instance_create(x + 48, y + 48, obj_floor);
                        instance_create(x + 64, y + 48, obj_floor);
                        instance_create(x + 32, y + 64, obj_floor);
                        instance_create(x + 48, y + 64, obj_floor);
                    }
                }
            }
            
            with (o51_DoorFloodRight)
                instance_destroy();
            
            with (o51_DoorFloodLeft)
                instance_destroy();
            
            with (o51_BoxFlood)
                instance_destroy();
            
            with (o51_BoxFlood2)
                instance_destroy();
            
            with (o51_StrayPapersFlood)
                instance_destroy();
            
            if (_floodLevel >= 1)
            {
                var _door = instance_create(1056, 3440, o51_DoorFloodRight);
                
                with (_door)
                {
                    var _warp = collision_rectangle(bbox_left - 16, bbox_top - 16, bbox_right + 16, bbox_bottom + 16, o51_Warp, false, true);
                    
                    with (_warp)
                        instance_destroy();
                }
                
                instance_create(1216, 3456, o51_DoorFloodLeft);
                instance_create(992, 3504 - (16 * _floodLevel), o51_BoxFlood);
                instance_create(1040, 3520 - (16 * _floodLevel), o51_StrayPapersFlood);
                instance_create(912, 3472 - (16 * _floodLevel), o51_StrayPapersFlood);
                instance_create(864, 3536 - (16 * _floodLevel), o51_BoxFlood2);
            }
            
            if (_floodLevel >= 0)
                instance_create(896, 3536 - (16 * _floodLevel), o51_StrayPapersFlood);
            
            with (o51_BasementTable)
                image_index = _floodLevel;
            
            with (o51_UtilityShelf)
                image_index = _floodLevel;
            
            with (o51_DoorFloodRight)
                image_index = _floodLevel;
            
            with (o51_MetalDoor)
                image_index = _floodLevel;
        }
    }
    
    with (o51_Grate)
    {
        if (!place_meeting(x, y, o51_Warp) && saveState[0] == 2)
        {
            isSolid = false;
            var _warp = instance_create(x, y + 16, o51_Warp);
            
            with (_warp)
                forceDir = 180;
        }
    }
    
    with (o51_LevinBed)
    {
        if (saveState[0] == 1)
        {
            with (o51_KCLevinSleeping)
                instance_destroy();
            
            with (o51_LX3_Levin)
                saveState[0] = 1;
            
            if (!instance_exists(o51_KCLevinWorking))
                instance_create(2512, 2640, o51_KCLevinWorking);
        }
        else
        {
            with (o51_KCLevinWorking)
                instance_destroy();
            
            with (o51_LX3_Levin)
                saveState[0] = 0;
        }
    }
    
    var _lanceInteractions = 0;
    
    with (o51_Plant_Cat)
    {
        if (saveState[0] >= 1)
            _lanceInteractions++;
    }
    
    with (o51_LX3_Milk)
    {
        if (saveState[0] >= 1)
            _lanceInteractions++;
    }
    
    if (_lanceInteractions >= 2 && !instance_exists(o51_LancelotSleeping) && o51_Game.areaID != o51_Game.AREA_VESTIBULE && o51_Game.areaID != o51_Game.AREA_MAIN_OFFICES)
    {
        instance_create(3280, 2672, o51_LancelotSleeping);
        
        with (o51_Lancelot)
            instance_destroy();
        
        with (o51_Lancelot2)
            instance_destroy();
        
        with (o51_CatsEyes)
            instance_destroy();
        
        with (o51_CatsEyes2)
            instance_destroy();
    }
    
    with (o51_CatsEyes)
    {
        if (scrOnScreen())
        {
            with (o51_Lancelot)
                instance_destroy();
            
            with (o51_Lancelot2)
                instance_destroy();
        }
    }
    
    with (o51_CatsEyes2)
    {
        if (scrOnScreen())
        {
            with (o51_Lancelot)
                instance_destroy();
            
            with (o51_Lancelot2)
                instance_destroy();
        }
    }
    
    with (o51_Player)
    {
        if (saveState[2] >= 2)
        {
            with (o51_DoorLockedAudio)
                instance_destroy();
        }
    }
    
    with (o51_Player)
    {
        if (saveState[2] >= 3)
        {
            with (o51_MusicDisk)
                instance_destroy();
        }
    }
    
    with (o51_Player)
    {
        if (saveState[2] >= 4)
        {
            with (o51_DoorLockedSpinzer)
                instance_destroy();
        }
        
        if (saveState[2] == 4)
        {
            with (o51_LX3_Milk)
                saveState[1] = 2;
            
            with (o51_Notepad)
                saveState[0] = 1;
            
            with (o51_MarkerCup)
                saveState[0] = 1;
        }
    }
    
    with (o51_Player)
    {
        if (saveState[2] >= 7)
        {
            with (o51_IanSpinzer)
            {
                if (!destroyTimer)
                    instance_destroy();
            }
            
            with (o51_IanSpinzerWatching)
                instance_destroy();
            
            with (o51_SpinzerWall)
                instance_destroy();
            
            with (o51_TriggerSpinzer)
                instance_destroy();
        }
    }
    
    with (o51_Player)
    {
        if (saveState[0] == 1 && saveState[1] == 5 && saveState[2] == 8)
        {
            with (o51_WarpRepeater)
                instance_destroy();
        }
    }
    
    with (o51_ChiffonBola)
    {
        if (saveState[0] == 1)
        {
            if (scrOnScreen())
            {
                with (o51_Game)
                    scrSfx(soundDisappear, 50);
                
                destroyTimer = 120;
            }
            else
            {
                instance_destroy();
            }
        }
    }
    
    with (o51_Helicopter)
    {
        if (saveState[0] >= 1)
            image_index = 2;
    }
    
    with (o51_Player)
    {
        if (saveState[0] == 1 && !instance_exists(o51_PaperBathroom))
        {
            with (o51_Toilet)
            {
                saveState[1] = 1;
                image_index = 1;
            }
            
            instance_create(1632, 2144, o51_PaperBathroom);
        }
    }
    
    with (o51_Player)
    {
        if (saveState[0] == 1 && saveState[1] == 5 && saveState[2] == 8)
        {
            with (o51_RedCar)
                saveState[0] = 1;
            
            with (o51_Phone_Lobby)
                saveState[0] = 2;
            
            if (!instance_exists(o51_Fire))
            {
                instance_create(2448, 3008, o51_Fire);
                instance_create(2464, 3056, o51_Fire);
                instance_create(2512, 3040, o51_Fire);
                instance_create(3824, 2336, o51_Fire);
                instance_create(3840, 2288, o51_Fire);
                instance_create(3872, 2320, o51_Fire);
                instance_create(3904, 2288, o51_Fire);
                instance_create(3904, 2304, o51_Fire);
            }
        }
    }
    
    with (o51_MilkPaper)
    {
        if (saveState[0] == 1 && !destroyTimer)
            instance_destroy();
    }
    
    scrSaveGame(0);
}
