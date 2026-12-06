function scr41_SaveGame(arg0)
{
    if (arg0 == 99)
    {
        with (o41_Game)
        {
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, -1);
            scrSetGoal(global.GARDEN_WIN, GARDEN_GOAL);
            return false;
        }
    }
    else if (arg0 == 0 || arg0 == 2)
    {
        with (o41_Game)
        {
            scrWriteReal("mmStars", global.mmStars);
            scrWriteReal("mmHPmax", global.mmHPmax);
            scrWriteReal("mmThrowPower", global.mmThrowPower);
            scrWriteReal("MAX_DEFAULT_X", MAX_DEFAULT_X);
            scrWriteReal("MAX_DEFAULT_Y", MAX_DEFAULT_Y);
            scrWriteString("MAX_DEFAULT_ROOM", room_get_name(MAX_DEFAULT_ROOM));
            scrWriteReal("MAX_DEFAULT_DIR", MAX_DEFAULT_DIR);
            scrWriteReal("maxHomeX", maxHomeX);
            scrWriteReal("maxHomeY", maxHomeY);
            scrWriteString("maxHomeRoom", room_get_name(maxHomeRoom));
            scrWriteReal("maxHomeDir", maxHomeDir);
            scrWriteReal("hours", clockHour);
            scrWriteReal("minutes", clockMin);
            scrWriteReal("seconds", clockSec);
            scrWriteReal("frames", clockFrames);
            scrWriteReal("goldHours", goldHour);
            scrWriteReal("goldMinutes", goldMin);
            scrWriteReal("goldSeconds", goldSec);
            scrWriteReal("cherryHours", cherryHour);
            scrWriteReal("cherryMinutes", cherryMin);
            scrWriteReal("cherrySeconds", cherrySec);
            scrWriteReal("lampOn", lampOn);
            
            if (arg0 != 2)
            {
                for (var i = 0; i < UP_NUM_UPGRADES; i++)
                    scrWriteReal("mmUpgrades_" + string(i), global.mmUpgrades[i]);
            }
            
            for (var i = 0; i < 100; i++)
                scrWriteReal("et_" + string(i), eventTracker[i]);
            
            scrWriteReal("babiesReturned", babiesReturned);
            scrWriteReal("virusCollected", virusCollected);
            scrWriteReal("algeanLessons", algeanLessons);
            scrWriteReal("bigStarsFound", bigStarsFound);
            
            if (is_array(hexanDialogue))
            {
                for (var i = 0; i < array_length(hexanDialogue); i++)
                {
                    scrWriteReal("hd_" + string(i) + "_0", hexanDialogue[i][0]);
                    scrWriteReal("hd_" + string(i) + "_1", hexanDialogue[i][1]);
                    scrWriteReal("hd_" + string(i) + "_2", hexanDialogue[i][2]);
                }
            }
            
            if (is_array(algeanDialogue))
            {
                for (var i = 0; i < array_length(algeanDialogue); i++)
                {
                    scrWriteReal("ad_" + string(i) + "_0", algeanDialogue[i][0]);
                    scrWriteReal("ad_" + string(i) + "_1", algeanDialogue[i][1]);
                    scrWriteReal("ad_" + string(i) + "_2", algeanDialogue[i][2]);
                }
            }
            
            if (is_array(beldorDialogue))
            {
                for (var i = 0; i < array_length(beldorDialogue); i++)
                {
                    scrWriteReal("bd_" + string(i) + "_0", beldorDialogue[i][0]);
                    scrWriteReal("bd_" + string(i) + "_1", beldorDialogue[i][1]);
                    scrWriteReal("bd_" + string(i) + "_2", beldorDialogue[i][2]);
                }
            }
            
            if (is_array(moldokDialogue))
            {
                for (var i = 0; i < array_length(moldokDialogue); i++)
                {
                    scrWriteReal("md_" + string(i) + "_0", moldokDialogue[i][0]);
                    scrWriteReal("md_" + string(i) + "_1", moldokDialogue[i][1]);
                    scrWriteReal("md_" + string(i) + "_2", moldokDialogue[i][2]);
                }
            }
            
            if (is_array(lampianDialogue))
            {
                for (var i = 0; i < array_length(lampianDialogue); i++)
                {
                    scrWriteReal("ld_" + string(i) + "_0", lampianDialogue[i][0]);
                    scrWriteReal("ld_" + string(i) + "_1", lampianDialogue[i][1]);
                    scrWriteReal("ld_" + string(i) + "_2", lampianDialogue[i][2]);
                }
            }
            
            if (is_array(microVisited))
            {
                for (var i = 0; i < array_length(microVisited); i++)
                {
                    scrWriteReal("mv_" + string(i) + "_0", microVisited[i][0]);
                    scrWriteReal("mv_" + string(i) + "_1", microVisited[i][1]);
                }
            }
            
            if (is_array(removedObjects))
            {
                for (var i = 0; i < array_length(removedObjects); i++)
                    scrWriteReal("ro_" + string(i), removedObjects[i]);
            }
            
            if (is_array(npcMemory))
            {
                for (var i = 0; i < array_length(npcMemory); i++)
                    scrWriteReal("npcM_" + string(i), npcMemory[i]);
            }
            
            if (arg0 != 2)
            {
                for (var i = 0; i <= 1; i++)
                {
                    scrWriteReal("hasObjStore_" + string(i), global.mmStoreObj[i].on);
                    scrWriteString("objSpriteStore_" + string(i), sprite_get_name(global.mmStoreObj[i].sprite));
                    scrWriteReal("objImageStore_" + string(i), global.mmStoreObj[i].image);
                    scrWriteString("objNameStore_" + string(i), object_get_name(global.mmStoreObj[i].type));
                    scrWriteReal("objShiftXStore_" + string(i), global.mmStoreObj[i].shiftX);
                    scrWriteReal("objShiftYStore_" + string(i), global.mmStoreObj[i].shiftY);
                    scrWriteReal("objAsymmetricalStore_" + string(i), global.mmStoreObj[i].asymmetrical);
                    scrWriteReal("objAddHeightStore_" + string(i), global.mmStoreObj[i].addHeight);
                    scrWriteReal("objCarryHeightStore_" + string(i), global.mmStoreObj[i].carryHeight);
                    scrWriteReal("objHPStore_" + string(i), global.mmStoreObj[i].hp);
                    scrWriteReal("objThrowDamageStore_" + string(i), global.mmStoreObj[i].throwDamage);
                    scrWriteReal("objIconLeftStore_" + string(i), global.mmStoreObj[i].iconLeft);
                    scrWriteReal("objIconTopStore_" + string(i), global.mmStoreObj[i].iconTop);
                    scrWriteReal("objPoisonedStore_" + string(i), global.mmStoreObj[i].poisoned);
                    scrWriteReal("objUnderControlStore_" + string(i), global.mmStoreObj[i].underControl);
                    scrWriteReal("objVulnerableStore_" + string(i), global.mmStoreObj[i].vulnerable);
                    scrWriteReal("objSeedStore_" + string(i), global.mmStoreObj[i].seed);
                    scrWriteReal("objImmuneStore_" + string(i), global.mmStoreObj[i].immune);
                    scrWriteReal("objCategoryStore_" + string(i), global.mmStoreObj[i].category);
                    scrWriteReal("objExplosiveStore_" + string(i), global.mmStoreObj[i].explosive);
                    scrWriteReal("objNuclearStore_" + string(i), global.mmStoreObj[i].nuclear);
                    scrWriteReal("objNuclearImmuneStore_" + string(i), global.mmStoreObj[i].nuclearImmune);
                    
                    if (global.mmStoreObj[i].spawnObj != -4)
                        scrWriteString("objSpawnObjStore_" + string(i), object_get_name(global.mmStoreObj[i].spawnObj));
                    else
                        scrWriteString("objSpawnObjStore_" + string(i), "");
                    
                    scrWriteReal("objSpawnShiftXStore_" + string(i), global.mmStoreObj[i].spawnShiftX);
                    scrWriteReal("objSpawnShiftYStore_" + string(i), global.mmStoreObj[i].spawnShiftY);
                    scrWriteReal("objSpawnShiftImage_" + string(i), global.mmStoreObj[i].spawnImage);
                    scrWriteReal("objSpawnShiftCount_" + string(i), global.mmStoreObj[i].spawnCount);
                    scrWriteReal("objSpawnShiftScript_" + string(i), global.mmStoreObj[i].spawnScript);
                    scrWriteReal("objSpawnShiftVar_" + string(i), global.mmStoreObj[i].spawnVar);
                    scrWriteReal("objFragileStore_" + string(i), global.mmStoreObj[i].fragile);
                    scrWriteReal("objRollStore_" + string(i), global.mmStoreObj[i].roll);
                    scrWriteReal("objStraightThrowStore_" + string(i), global.mmStoreObj[i].straightThrow);
                    scrWriteReal("objHeavyStore_" + string(i), global.mmStoreObj[i].heavy);
                    scrWriteReal("objWillReturnStore_" + string(i), global.mmStoreObj[i].willReturn);
                    scrWriteReal("objFlyingStore_" + string(i), global.mmStoreObj[i].flying);
                    scrWriteReal("objSingleThrowStore_" + string(i), global.mmStoreObj[i].singleThrow);
                    scrWriteReal("objClimberStore_" + string(i), global.mmStoreObj[i].climber);
                    scrWriteReal("objWallGrabberStore_" + string(i), global.mmStoreObj[i].wallGrabber);
                    scrWriteReal("objNoShardsStore_" + string(i), global.mmStoreObj[i].noShards);
                    scrWriteReal("objWillExplodeStore_" + string(i), global.mmStoreObj[i].willExplode);
                    scrWriteReal("objStruggleStore_" + string(i), global.mmStoreObj[i].struggle);
                    scrWriteReal("objParachuteStore_" + string(i), global.mmStoreObj[i].parachute);
                    scrWriteString("objCarrySprite_" + string(i), sprite_get_name(global.mmStoreObj[i].carrySprite));
                }
            }
            
            scrSetRecord(false, global.mmStars);
            scrSetRecord(true, global.mmStars);
            
            if (arg0 != 2)
            {
                var _numUpgradesFound = 0;
                var _totalUpgrades = 0;
                
                for (var i = 0; i < UP_NUM_UPGRADES; i++)
                {
                    if (global.mmUpgrades[i])
                        _numUpgradesFound += global.mmUpgrades[i];
                    
                    _totalUpgrades += UP_LEVELS[i];
                }
                
                _numUpgradesFound += floor(global.mmHPmax - 3);
                _totalUpgrades += 7;
                _numUpgradesFound += global.mmThrowPower;
                _totalUpgrades += 8;
                scrSetDetail(1, string(_numUpgradesFound) + "/" + string(_totalUpgrades));
            }
            
            scrSetDetail(2, bigStarsFound);
            
            if (eventTracker[EVENT_EARNED_GOLD])
            {
                var clockString;
                
                if (goldHour <= 12)
                    clockString = string(goldHour) + ":";
                else
                    clockString = string(12 - goldHour) + ":";
                
                if (goldMin < 10)
                    clockString += ("0" + string(goldMin));
                else
                    clockString += string(goldMin);
                
                if (COMPLEX_TIME)
                {
                    if (goldSec >= 10)
                        clockString += ("." + string(goldSec));
                    else
                        clockString += (".0" + string(goldSec));
                }
                
                if (global.language != global.LANG_JAPANESE)
                {
                    if (goldHour < 12)
                        clockString += " PM";
                    else
                        clockString += " AM";
                }
                else if (goldHour < 12)
                {
                    clockString = "ごご" + clockString;
                }
                else
                {
                    clockString = "ごぜん" + clockString;
                }
                
                scrSetDetail(3, clockString);
            }
            
            if (timeReversed)
            {
                var clockString;
                
                if (cherryHour <= 12)
                    clockString = string(cherryHour) + ":";
                else
                    clockString = string(12 - cherryHour) + ":";
                
                if (cherryMin < 10)
                    clockString += ("0" + string(cherryMin));
                else
                    clockString += string(cherryMin);
                
                if (COMPLEX_TIME)
                {
                    if (cherrySec >= 10)
                        clockString += ("." + string(cherrySec));
                    else
                        clockString += (".0" + string(cherrySec));
                }
                
                if (global.language != global.LANG_JAPANESE)
                {
                    if (cherryHour < 12)
                        clockString += " PM";
                    else
                        clockString += " AM";
                }
                else if (cherryHour < 12)
                {
                    clockString = "ごご" + clockString;
                }
                else
                {
                    clockString = "ごぜん" + clockString;
                }
                
                scrSetDetail(4, clockString);
            }
            
            return true;
        }
    }
    else if (arg0 == 1)
    {
        with (o41_Game)
        {
            global.mmStars = scrReadReal("mmStars", 0);
            global.mmHPmax = scrReadReal("mmHPmax", 3);
            global.mmHP = global.mmHPmax;
            global.mmThrowPower = scrReadReal("mmThrowPower", 0);
            MAX_DEFAULT_X = scrReadReal("MAX_DEFAULT_X", MAX_DEFAULT_X);
            MAX_DEFAULT_Y = scrReadReal("MAX_DEFAULT_Y", MAX_DEFAULT_Y);
            var _name = scrReadString("MAX_DEFAULT_ROOM", "");
            var _index = asset_get_index(_name);
            
            if (_index != -1)
                MAX_DEFAULT_ROOM = _index;
            
            MAX_DEFAULT_DIR = scrReadReal("MAX_DEFAULT_DIR", MAX_DEFAULT_DIR);
            maxHomeX = scrReadReal("maxHomeX", maxHomeX);
            maxHomeY = scrReadReal("maxHomeY", maxHomeY);
            _name = scrReadString("maxHomeRoomM", "");
            _index = asset_get_index(_name);
            
            if (_index != -1)
                maxHomeRoom = _index;
            
            maxHomeDir = scrReadReal("maxHomeDir", maxHomeDir);
            clockHour = scrReadReal("hours", 5);
            clockMin = scrReadReal("minutes", 12);
            clockSec = scrReadReal("seconds", 0);
            clockFrames = scrReadReal("frames", 0);
            goldHour = scrReadReal("goldHours", 999);
            goldMin = scrReadReal("goldMinutes", 999);
            goldSec = scrReadReal("goldSeconds", 999);
            cherryHour = scrReadReal("cherryHours", 999);
            cherryMin = scrReadReal("cherryMinutes", 999);
            cherrySec = scrReadReal("cherrySeconds", 999);
            lampOn = scrReadReal("lampOn", true);
            
            for (i = 0; i < UP_NUM_UPGRADES; i++)
                global.mmUpgrades[i] = scrReadReal("mmUpgrades_" + string(i), false);
            
            for (i = 0; i < 100; i++)
                eventTracker[i] = scrReadReal("et_" + string(i), false);
            
            babiesReturned = scrReadReal("babiesReturned", 0);
            virusCollected = scrReadReal("virusCollected", -4);
            algeanLessons = scrReadReal("algeanLessons", 0);
            bigStarsFound = scrReadReal("bigStarsFound", 0);
            hexanDialogue = false;
            var i = 0;
            
            while (true)
            {
                var getVal0 = scrReadReal("hd_" + string(i) + "_0", -1);
                var getVal1 = scrReadReal("hd_" + string(i) + "_1", -1);
                var getVal2 = scrReadReal("hd_" + string(i) + "_2", -1);
                
                if (getVal0 != -1)
                {
                    hexanDialogue[i][0] = getVal0;
                    hexanDialogue[i][1] = getVal1;
                    hexanDialogue[i][2] = getVal2;
                    i++;
                }
                else
                {
                    break;
                }
            }
            
            algeanDialogue = false;
            i = 0;
            
            while (true)
            {
                var getVal0 = scrReadReal("ad_" + string(i) + "_0", -1);
                var getVal1 = scrReadReal("ad_" + string(i) + "_1", -1);
                var getVal2 = scrReadReal("ad_" + string(i) + "_2", -1);
                
                if (getVal0 != -1)
                {
                    algeanDialogue[i][0] = getVal0;
                    algeanDialogue[i][1] = getVal1;
                    algeanDialogue[i][2] = getVal2;
                    i++;
                }
                else
                {
                    break;
                }
            }
            
            beldorDialogue = false;
            i = 0;
            
            while (true)
            {
                var getVal0 = scrReadReal("bd_" + string(i) + "_0", -1);
                var getVal1 = scrReadReal("bd_" + string(i) + "_1", -1);
                var getVal2 = scrReadReal("bd_" + string(i) + "_2", -1);
                
                if (getVal0 != -1)
                {
                    beldorDialogue[i][0] = getVal0;
                    beldorDialogue[i][1] = getVal1;
                    beldorDialogue[i][2] = getVal2;
                    i++;
                }
                else
                {
                    break;
                }
            }
            
            moldokDialogue = false;
            i = 0;
            
            while (true)
            {
                var getVal0 = scrReadReal("md_" + string(i) + "_0", -1);
                var getVal1 = scrReadReal("md_" + string(i) + "_1", -1);
                var getVal2 = scrReadReal("md_" + string(i) + "_2", -1);
                
                if (getVal0 != -1)
                {
                    moldokDialogue[i][0] = getVal0;
                    moldokDialogue[i][1] = getVal1;
                    moldokDialogue[i][2] = getVal2;
                    i++;
                }
                else
                {
                    break;
                }
            }
            
            lampianDialogue = false;
            i = 0;
            
            while (true)
            {
                var getVal0 = scrReadReal("ld_" + string(i) + "_0", -1);
                var getVal1 = scrReadReal("ld_" + string(i) + "_1", -1);
                var getVal2 = scrReadReal("ld_" + string(i) + "_2", -1);
                
                if (getVal0 != -1)
                {
                    lampianDialogue[i][0] = getVal0;
                    lampianDialogue[i][1] = getVal1;
                    lampianDialogue[i][2] = getVal2;
                    i++;
                }
                else
                {
                    break;
                }
            }
            
            microVisited = false;
            i = 0;
            
            while (true)
            {
                var getVal0 = scrReadReal("mv_" + string(i) + "_0", -1);
                var getVal1 = scrReadReal("mv_" + string(i) + "_1", -1);
                
                if (getVal0 != -1)
                {
                    microVisited[i][0] = getVal0;
                    microVisited[i][1] = getVal1;
                    i++;
                }
                else
                {
                    break;
                }
            }
            
            removedObjects = false;
            i = 0;
            
            while (true)
            {
                var getVal = scrReadReal("ro_" + string(i), -1);
                
                if (getVal != -1)
                {
                    removedObjects[i] = getVal;
                    i++;
                }
                else
                {
                    break;
                }
            }
            
            npcMemory = false;
            i = 0;
            
            while (true)
            {
                var getVal = scrReadReal("npcM_" + string(i), -1);
                
                if (getVal != -1)
                {
                    npcMemory[i] = getVal;
                    i++;
                }
                else
                {
                    break;
                }
            }
            
            for (i = 0; i <= 1; i++)
            {
                global.mmStoreObj[i].on = scrReadReal("hasObjStore_" + string(i), 0);
                _name = scrReadString("objSpriteStore_" + string(i), "");
                global.mmStoreObj[i].sprite = asset_get_index(_name);
                
                if (global.mmStoreObj[i].sprite == -1)
                {
                    global.mmStoreObj[i].sprite = -4;
                    global.mmStoreObj[i].on = false;
                    global.mmStoreObj[i].seed = 0;
                    global.mmStoreObj[i].type = -4;
                }
                
                global.mmStoreObj[i].image = scrReadReal("objImageStore_" + string(i), 0);
                _name = scrReadString("objNameStore_" + string(i), "");
                global.mmStoreObj[i].type = asset_get_index(_name);
                
                if (global.mmStoreObj[i].type == -1)
                    global.mmStoreObj[i].type = -4;
                
                global.mmStoreObj[i].shiftX = scrReadReal("objShiftXStore_" + string(i), 0);
                global.mmStoreObj[i].shiftY = scrReadReal("objShiftYStore_" + string(i), 0);
                global.mmStoreObj[i].asymmetrical = scrReadReal("objAsymmetricalStore_" + string(i), 0);
                global.mmStoreObj[i].addHeight = scrReadReal("objAddHeightStore_" + string(i), 0);
                global.mmStoreObj[i].carryHeight = scrReadReal("objCarryHeightStore_" + string(i), 0);
                global.mmStoreObj[i].hp = scrReadReal("objHPStore_" + string(i), 0);
                global.mmStoreObj[i].throwDamage = scrReadReal("objThrowDamageStore_" + string(i), 0);
                global.mmStoreObj[i].iconLeft = scrReadReal("objIconLeftStore_" + string(i), 0);
                global.mmStoreObj[i].iconTop = scrReadReal("objIconTopStore_" + string(i), 0);
                global.mmStoreObj[i].poisoned = scrReadReal("objPoisonedStore_" + string(i), 0);
                global.mmStoreObj[i].underControl = scrReadReal("objUnderControlStore_" + string(i), 0);
                global.mmStoreObj[i].vulnerable = scrReadReal("objVulnerableStore_" + string(i), 0);
                global.mmStoreObj[i].seed = scrReadReal("objSeedStore_" + string(i), 0);
                global.mmStoreObj[i].immune = scrReadReal("objImmuneStore_" + string(i), 0);
                global.mmStoreObj[i].category = scrReadReal("objCategoryStore_" + string(i), 0);
                global.mmStoreObj[i].explosive = scrReadReal("objExplosiveStore_" + string(i), 0);
                global.mmStoreObj[i].nuclear = scrReadReal("objNuclearStore_" + string(i), 0);
                global.mmStoreObj[i].nuclearImmune = scrReadReal("objNuclearImmuneStore_" + string(i), 0);
                _name = scrReadString("objSpawnObjStore_" + string(i), "");
                
                if (_name != "")
                {
                    global.mmStoreObj[i].spawnObj = asset_get_index(_name);
                    
                    if (global.mmStoreObj[i].spawnObj == -1)
                    {
                        global.mmStoreObj[i].sprite = -4;
                        global.mmStoreObj[i].on = false;
                        global.mmStoreObj[i].seed = 0;
                        global.mmStoreObj[i].type = -4;
                    }
                }
                else
                {
                    global.mmStoreObj[i].spawnObj = -4;
                }
                
                global.mmStoreObj[i].spawnShiftX = scrReadReal("objSpawnShiftXStore_" + string(i), 0);
                global.mmStoreObj[i].spawnShiftY = scrReadReal("objSpawnShiftYStore_" + string(i), 0);
                global.mmStoreObj[i].fragile = scrReadReal("objFragileStore_" + string(i), 0);
                global.mmStoreObj[i].roll = scrReadReal("objRollStore_" + string(i), 0);
                global.mmStoreObj[i].straightThrow = scrReadReal("objStraightThrowStore_" + string(i), 0);
                global.mmStoreObj[i].heavy = scrReadReal("objHeavyStore_" + string(i), 0);
                global.mmStoreObj[i].willReturn = scrReadReal("objWillReturnStore_" + string(i), 0);
                global.mmStoreObj[i].flying = scrReadReal("objFlyingStore_" + string(i), 0);
                global.mmStoreObj[i].singleThrow = scrReadReal("objSingleThrowStore_" + string(i), 0);
                global.mmStoreObj[i].climber = scrReadReal("objClimberStore_" + string(i), 0);
                global.mmStoreObj[i].wallGrabber = scrReadReal("objWallGrabberStore_" + string(i), 0);
                global.mmStoreObj[i].noShards = scrReadReal("objNoShardsStore_" + string(i), 0);
                global.mmStoreObj[i].willExplode = scrReadReal("objWillExplodeStore_" + string(i), 0);
                global.mmStoreObj[i].struggle = scrReadReal("objStruggleStore_" + string(i), 0);
                global.mmStoreObj[i].parachute = scrReadReal("objParachuteStore_" + string(i), 0);
                _name = scrReadString("objCarrySprite_" + string(i), "");
                global.mmStoreObj[i].carrySprite = asset_get_index(_name);
                
                if (global.mmStoreObj[i].carrySprite == -1)
                {
                    global.mmStoreObj[i].sprite = -4;
                    global.mmStoreObj[i].on = false;
                    global.mmStoreObj[i].seed = 0;
                    global.mmStoreObj[i].type = -4;
                }
            }
        }
    }
    
    return false;
}
