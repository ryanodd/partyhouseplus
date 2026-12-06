function scr07_SaveGame(arg0)
{
    if (arg0 == 99)
    {
        with (o07__Game)
        {
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, -1);
            scrSetGoal(global.GARDEN_WIN, -1);
        }
        
        return false;
    }
    else if (arg0 == 0)
    {
        if (!ver(o07__Game))
            exit;
        
        if (o07__Game.state != 1000 && o07__Game.state != UnknownEnum.Value_m99)
        {
            if (saveAtStation)
            {
                var _savestation = instance_nearest(o07_Player.x, o07_Player.y, o07_SaveStation);
                
                if (_savestation == -4)
                    return false;
                
                scrWriteReal("posX", _savestation.x + 16);
                scrWriteReal("posY", _savestation.y + 33);
                scrWriteReal("posFlip", false);
            }
            else
            {
                scrWriteReal("posX", o07__Game.savePosX);
                scrWriteReal("posY", o07__Game.savePosY);
                scrWriteReal("posFlip", o07__Game.savePosFlip);
            }
            
            var _currRoom = o07__Game.GMS_ROOM_GRAVGUNS;
            
            if (room == rm07_GravGuns2)
                _currRoom = o07__Game.GMS_ROOM_GRAVGUNS_2;
            else if (room == rm07_GravGuns3)
                _currRoom = o07__Game.GMS_ROOM_GRAVGUNS_3;
            else if (room == rm07_GravGuns4)
                _currRoom = o07__Game.GMS_ROOM_GRAVGUNS_4;
            
            scrWriteReal("room", _currRoom);
            scrWriteReal("area", o07__Game.currArea);
            scrWriteReal("areaX", o07__Game.areaX);
            scrWriteReal("areaY", o07__Game.areaY);
            scrWriteReal("areaWidth", o07__Game.areaWidth);
            scrWriteReal("areaHeight", o07__Game.areaHeight);
        }
        else if (o07__Game.state != UnknownEnum.Value_m99)
        {
            if (global.g07_totalTime < global.g07_bestTime || global.g07_bestTime == -1)
            {
                global.g07_bestTime = global.g07_totalTime;
                scrWriteReal("bestTime", global.g07_totalTime);
            }
        }
        
        if (o07__Game.state != UnknownEnum.Value_m99)
        {
            scrWriteReal("hpMax", o07__Game.hpMax);
            scrWriteReal("cloneMax", o07__Game.cloneMax);
            scrWriteReal("shieldCount", o07__Game.shields);
            scrWriteReal("shortcut0", o07__Game.permaSwitch[0]);
            scrWriteReal("shortcut1", o07__Game.permaSwitch[1]);
            scrWriteReal("shortcut2", o07__Game.permaSwitch[2]);
            scrWriteReal("shortcut3", o07__Game.permaSwitch[3]);
            scrWriteReal("code0", o07__Game.codes[0]);
            scrWriteReal("code1", o07__Game.codes[1]);
            scrWriteReal("code2", o07__Game.codes[2]);
            scrWriteReal("code3", o07__Game.codes[3]);
            scrWriteReal("modFlame", o07__Game.modSlot[0]);
            scrWriteReal("modMulti", o07__Game.modSlot[1]);
            scrWriteReal("modPulse", o07__Game.modSlot[2]);
            scrWriteReal("modForce", o07__Game.modSlot[3]);
            scrWriteReal("modLimit", o07__Game.modLimit);
            scrWriteReal("clearance", o07__Game.clearanceLevel);
            scrWriteReal("missionCurr", o07__Game.missionCurr);
            scrWriteString("missionText", o07__Game.missionTextID);
            
            for (var _i = 0; _i < ds_list_size(o07__Game.upgradeCollected); _i++)
            {
                var _pos = ds_list_find_value(o07__Game.upgradeCollected, _i);
                scrWriteReal("collectListX" + string(_i), _pos[0]);
                scrWriteReal("collectListY" + string(_i), _pos[1]);
            }
            
            for (var _i = 0; _i < 128; _i++)
                scrWriteReal("areaVisited" + string(_i), o07__Game.areaVisited[_i]);
            
            for (var _x = 0; _x < 11; _x++)
            {
                for (var _y = 0; _y < 11; _y++)
                {
                    scrWriteReal("areaInterest1_" + string(_x) + "_" + string(_y), ds_grid_get(o07__Game.areaInterest1, _x, _y));
                    scrWriteReal("areaInterest2_" + string(_x) + "_" + string(_y), ds_grid_get(o07__Game.areaInterest2, _x, _y));
                    scrWriteReal("areaInterest3_" + string(_x) + "_" + string(_y), ds_grid_get(o07__Game.areaInterest3, _x, _y));
                    scrWriteReal("areaInterest4_" + string(_x) + "_" + string(_y), ds_grid_get(o07__Game.areaInterest4, _x, _y));
                }
                
                for (var _y = 0; _y < 11; _y++)
                {
                    scrWriteReal("doorGrid1_" + string(_x) + "_" + string(_y), ds_grid_get(o07__Game.doorGrid1, _x, _y));
                    scrWriteReal("doorGrid2_" + string(_x) + "_" + string(_y), ds_grid_get(o07__Game.doorGrid2, _x, _y));
                    scrWriteReal("doorGrid3_" + string(_x) + "_" + string(_y), ds_grid_get(o07__Game.doorGrid3, _x, _y));
                    scrWriteReal("doorGrid4_" + string(_x) + "_" + string(_y), ds_grid_get(o07__Game.doorGrid4, _x, _y));
                }
            }
            
            for (var _i = 0; _i < 20; _i++)
            {
                scrWriteReal(string("miniBossDefeatedX{0}", _i), o07__Game.miniBossDefeated[_i][0]);
                scrWriteReal(string("miniBossDefeatedY{0}", _i), o07__Game.miniBossDefeated[_i][1]);
            }
            
            instance_activate_object(o07__Item);
            
            with (o07__Item)
                event_perform(ev_alarm, 0);
        }
        
        var _percent = scr07_CalculateCompletionPercentage();
        var _save_time = "N/A";
        
        if (global.g07_bestTime != -1)
        {
            var _hours = string_replace(string_format(min(floor(global.g07_bestTime / 3600), 99), 2, 0), " ", "0");
            var _minutes = string_replace(string_format(floor(global.g07_bestTime / 60) % 60, 2, 0), " ", "0");
            var _seconds = string_replace(string_format(floor(global.g07_bestTime) % 60, 2, 0), " ", "0");
            _save_time = _hours + ":" + _minutes + ":" + _seconds;
        }
        
        scrSetDetail(1, string(_percent[0]) + "%");
        scrSetDetail(2, string(_percent[1]) + "%");
        scrSetDetail(3, global.g07_totalDeathCount);
        scrWriteReal("totalDeathCount", global.g07_totalDeathCount);
        scrWriteReal("totalKillCount", global.g07_totalKillCount);
        scrWriteReal("totalLeechCount", global.g07_totalLeechCount);
        scrWriteReal("bestTime", global.g07_bestTime);
        scrWriteReal("currentTime", global.g07_totalTime);
        scrSetRecord(false, _percent[2]);
        scrSetRecord(true, _percent[2]);
        return true;
    }
    else
    {
        with (o07__Game)
        {
            hpMax = scrReadReal("hpMax", 75);
            hp = hpMax;
            cloneMax = scrReadReal("cloneMax", 2);
            cloneCount = cloneMax;
            shields = scrReadReal("shieldCount", 0);
            currArea = scrReadReal("area", 0);
            areaX = scrReadReal("areaX", 768);
            areaY = scrReadReal("areaY", 864);
            areaWidth = scrReadReal("areaWidth", screenWidth * 4);
            areaHeight = scrReadReal("areaHeight", screenHeight);
            clearanceLevel = scrReadReal("clearance", 0);
            permaSwitch[0] = scrReadReal("shortcut0", -1);
            permaSwitch[1] = scrReadReal("shortcut1", -1);
            permaSwitch[2] = scrReadReal("shortcut2", -1);
            permaSwitch[3] = scrReadReal("shortcut3", -1);
            codes[0] = scrReadReal("code0", 0);
            codes[1] = scrReadReal("code1", 0);
            codes[2] = scrReadReal("code2", 0);
            codes[3] = scrReadReal("code3", 0);
            modSlot[0] = scrReadReal("modFlame", 0);
            modSlot[1] = scrReadReal("modMulti", 0);
            modSlot[2] = scrReadReal("modPulse", 0);
            modSlot[3] = scrReadReal("modForce", 0);
            modLimit = scrReadReal("modLimit", 2);
            missionCurr = scrReadReal("missionCurr", 0);
            missionText = scrString(scrReadString("missionText", "mission_start"));
            global.g07_totalDeathCount = scrReadReal("totalDeathCount", 0);
            global.g07_totalKillCount = scrReadReal("totalKillCount", 0);
            global.g07_totalLeechCount = scrReadReal("totalLeechCount", 0);
            global.g07_bestTime = scrReadReal("bestTime", -1);
            global.g07_totalTime = scrReadReal("currentTime", 0);
            var _f = 0;
            var pos = array_create(50);
            
            repeat (50)
            {
                var _pos = array_create(2);
                
                if (scrReadReal("collectListX" + string(_f), -1) == -1 && scrReadReal("collectListY" + string(_f), -1) == -1)
                    continue;
                
                _pos[0] = scrReadReal("collectListX" + string(_f), -1);
                _pos[1] = scrReadReal("collectListY" + string(_f), -1);
                pos[_f] = _pos;
                ds_list_set(upgradeCollected, _f, pos[_f]);
                trace("COLLECTED ITEM", _f);
                _f++;
            }
            
            for (var _i = 0; _i < 200; _i++)
                areaVisited[_i] = scrReadReal("areaVisited" + string(_i), 0);
            
            for (var _x = 0; _x < 11; _x++)
            {
                for (var _y = 0; _y < 11; _y++)
                {
                    ds_grid_set(areaInterest1, _x, _y, scrReadReal("areaInterest1_" + string(_x) + "_" + string(_y), 0));
                    ds_grid_set(areaInterest2, _x, _y, scrReadReal("areaInterest2_" + string(_x) + "_" + string(_y), 0));
                    ds_grid_set(areaInterest3, _x, _y, scrReadReal("areaInterest3_" + string(_x) + "_" + string(_y), 0));
                    ds_grid_set(areaInterest4, _x, _y, scrReadReal("areaInterest4_" + string(_x) + "_" + string(_y), 0));
                }
                
                for (var _y = 0; _y < 11; _y++)
                {
                    ds_grid_set(doorGrid1, _x, _y, scrReadReal("doorGrid1_" + string(_x) + "_" + string(_y), 0));
                    ds_grid_set(doorGrid2, _x, _y, scrReadReal("doorGrid2_" + string(_x) + "_" + string(_y), 0));
                    ds_grid_set(doorGrid3, _x, _y, scrReadReal("doorGrid3_" + string(_x) + "_" + string(_y), 0));
                    ds_grid_set(doorGrid4, _x, _y, scrReadReal("doorGrid4_" + string(_x) + "_" + string(_y), 0));
                }
            }
            
            ds_grid_set(areaInterest1, 4, 7, 0);
            ds_grid_set(areaInterest2, 0, 3, 0);
            var _room = scrReadReal("room", GMS_ROOM_GRAVGUNS);
            var _roomGoto = rm07_GravGuns;
            
            if (_room == GMS_ROOM_GRAVGUNS_2)
                _roomGoto = rm07_GravGuns2;
            else if (_room == GMS_ROOM_GRAVGUNS_3)
                _roomGoto = rm07_GravGuns3;
            else if (_room == GMS_ROOM_GRAVGUNS_4)
                _roomGoto = rm07_GravGuns4;
            
            if (room != _roomGoto)
            {
                room_goto(_roomGoto);
                ds_grid_destroy(areaGrid);
                scr07_DefineAreas(_roomGoto);
                ds_grid_destroy(tile_grid);
                tile_grid = ds_grid_create(room_width div 16, room_height div 16);
                tileFlicker = 50;
                mapRoom = _roomGoto;
                alarm[1] = 2;
                alarm[2] = 1;
            }
            
            for (var _i = 0; _i < 20; _i++)
                o07__Game.miniBossDefeated[_i] = [scrReadReal(string("miniBossDefeatedX{0}", _i), 0), scrReadReal(string("miniBossDefeatedY{0}", _i), 0)];
            
            loadRoom = true;
            loadPlayerX = scrReadReal("posX", o07_Player.x);
            loadPlayerY = scrReadReal("posY", o07_Player.y);
            loadPlayerFlip = scrReadReal("posFlip", false);
            
            if (!(loadPlayerX == o07_Player.x && loadPlayerY == o07_Player.y && _roomGoto == rm07_GravGuns) || scrReadNewGameStatus())
            {
                introPlaying = 0;
                
                if (!scrReadReal("percentageCorrection", false))
                {
                    scr07_PercentCorrection();
                    scrWriteReal("percentageCorrection", true);
                }
            }
            else
            {
                scrWriteReal("percentageCorrection", true);
            }
            
            with (o07_Player)
            {
                x = scrReadReal("posX", 0);
                y = scrReadReal("posY", 0);
                flip = scrReadReal("posFlip", false);
                respawnPosX = x;
                respawnPosY = y;
                set_xview((x div o07__Game.screenWidth) * o07__Game.screenWidth);
                
                if (room == rm07_GravGuns)
                    set_yview((y div o07__Game.screenHeight) * o07__Game.screenHeight);
                else
                    set_yview((y div o07__Game.screenHeightEx) * o07__Game.screenHeightEx);
                
                o07__Game.scrollSpeed = 0;
                yLand = y;
                yLandPrev = y;
            }
            
            alarm[0] = 5;
            scrDeactivateOutsideArea(areaX, areaY, areaWidth, areaHeight);
            instance_activate_object(obj_jumpthrubox);
            instance_activate_object(o07__eAcid);
            instance_activate_object(o07_DoorIn);
            instance_activate_object(o07_zDoorBlock);
            instance_activate_object(o07_eSpikesRed);
            instance_activate_object(o07_EnemyWall);
            instance_activate_object(o07_SwitchWall);
            instance_activate_object(o07_SwitchWall_Permanent);
            instance_activate_object(o07_WallBlock);
            instance_activate_object(o07_WallBreak);
            instance_activate_object(o07_WallExplode);
            instance_activate_object(o07_Player);
            
            with (o07_SwitchWall)
                active = true;
            
            with (o07_SwitchWall_Permanent)
                active = true;
            
            with (o07_WallExplode)
                exploding = -1;
            
            with (o07_EnemyRespawner)
            {
                if (!instance_exists(owner))
                    respawnCount = 0;
                
                if (respawnCount <= 0)
                    event_user(0);
            }
        }
    }
    
    return false;
}

enum UnknownEnum
{
    Value_m99 = -99
}
