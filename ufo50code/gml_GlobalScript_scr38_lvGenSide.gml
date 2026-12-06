function scr38_lvGenSide(arg0, arg1)
{
    var _caveNumber = arg0;
    var _caveType = arg1;
    var lvSizFull;
    
    if (_caveNumber == 0)
        lvSizFull = 120;
    else
        lvSizFull = 80;
    
    var ycave = -((_caveNumber + 1) * 1000);
    var lvSiz = 0;
    var lvSub = ds_grid_create(lvSizFull * 2, 14);
    ds_grid_clear(lvSub, 10);
    var sub = -1;
    var subPrev = -1;
    var mirrored = false;
    var ABblock = scrChoose(false, true);
    var fin = false;
    var lv = floor(global.g38_level * 0.5);
    var xtile = 64 + (64 * lv);
    var ytile = 256;
    
    if (lv > 2)
    {
        xtile -= 256;
        ytile += 128;
    }
    
    var gantlet = false;
    
    if (_caveNumber == 2)
    {
        if (global.g38_level == 0 || global.g38_level == 5 || global.g38_level == 6 || global.g38_level == 7 || global.g38_level == 11)
        {
            if (scrIRandom(2) == 0)
                gantlet = true;
        }
    }
    
    while (!fin)
    {
        if (lvSiz == 0)
        {
            if (_caveType == CAVE_STAR || _caveType == CAVE_SMALL)
            {
                sub = subLv[0];
            }
            else if (_caveType == CAVE_SHORTCUT)
            {
                sub = subLv[9];
                fin = true;
            }
            else if (_caveType == CAVE_MEGA_STORE)
            {
                sub = subLv[8];
                fin = true;
            }
            else
            {
                if (gantlet)
                    sub = subLv[4];
                else
                    sub = subLv[scrChoose(5, 6, 7)];
                
                fin = true;
            }
        }
        else if (lvSiz >= lvSizFull)
        {
            mirrored = false;
            
            if (_caveType == CAVE_STAR)
            {
                if ((global.g38_level % 2) == 0 || global.g38_level == 13)
                {
                    caveBGM[_caveNumber] = bgm38_cave;
                    sub = subLv[1];
                }
                else
                {
                    caveBGM[_caveNumber] = bgm38_rotondo;
                    sub = subLv[3];
                }
            }
            else if (_caveType == CAVE_SMALL)
            {
                caveBGM[_caveNumber] = bgm38_cave;
                sub = subLv[2];
            }
            
            fin = true;
        }
        else
        {
            while (sub == subPrev)
            {
                mirrored = scrChoose(false, true);
                ABblock = scrChoose(false, true);
                var lvBase = (lv + 1) * 10;
                sub = subLv[scrIRandomRange(lvBase, lvBase + 9)];
            }
        }
        
        subPrev = sub;
        strLen = string_length(sub);
        subWidth = strLen / 14;
        
        for (var j = 1; j <= strLen; j++)
        {
            var xx;
            
            if (!mirrored)
                xx = lvSiz + ((j - 1) % subWidth);
            else
                xx = (lvSiz + subWidth) - 1 - ((j - 1) % subWidth);
            
            var yy = (j - 1) div subWidth;
            var type = string_char_at(sub, j);
            
            if (type == "x")
            {
                ds_grid_set(lvSub, xx, yy, 0);
            }
            else if (type == "X")
            {
                ds_grid_set(lvSub, xx, yy, 1);
            }
            else if (type == "v")
            {
                ds_grid_set(lvSub, xx, yy, 5);
            }
            else if (type == "D")
            {
                ds_grid_set(lvSub, xx, yy, 50);
            }
            else if (type == "E")
            {
                ds_grid_set(lvSub, xx, yy, 51);
            }
            else if (type == "K")
            {
                ds_grid_set(lvSub, xx, yy, 60);
            }
            else if (type == "0")
            {
                ds_grid_set(lvSub, xx, yy, 100);
            }
            else if (type == "1")
            {
                ds_grid_set(lvSub, xx, yy, 101);
            }
            else if (type == "2")
            {
                ds_grid_set(lvSub, xx, yy, 102);
            }
            else if (type == "3")
            {
                ds_grid_set(lvSub, xx, yy, 103);
            }
            else if (type == "4")
            {
                ds_grid_set(lvSub, xx, yy, 104);
            }
            else if (type == "5")
            {
                ds_grid_set(lvSub, xx, yy, 105);
            }
            else if (type == "6")
            {
                ds_grid_set(lvSub, xx, yy, 106);
            }
            else if (type == "7")
            {
                ds_grid_set(lvSub, xx, yy, 107);
            }
            else if (type == "8")
            {
                ds_grid_set(lvSub, xx, yy, 108);
            }
            else if (type == "9")
            {
                ds_grid_set(lvSub, xx, yy, 109);
            }
            else if (type == "o")
            {
                ds_grid_set(lvSub, xx, yy, 200);
            }
            else if (type == "b")
            {
                ds_grid_set(lvSub, xx, yy, 160);
            }
            else if (type == "U")
            {
                ds_grid_set(lvSub, xx, yy, 150);
            }
            else if (type == "A")
            {
                if (ABblock)
                    ds_grid_set(lvSub, xx, yy, 210);
            }
            else if (type == "B")
            {
                if (!ABblock)
                    ds_grid_set(lvSub, xx, yy, 211);
            }
            
            if (mirrored)
            {
                if (lv == 1)
                {
                    if (type == "2")
                    {
                        ds_grid_set(lvSub, xx - 1, yy, 102);
                        ds_grid_set(lvSub, xx, yy, 10);
                    }
                    
                    if (type == "5")
                        ds_grid_set(lvSub, xx, yy, 107);
                    else if (type == "7")
                        ds_grid_set(lvSub, xx, yy, 105);
                }
                else if (lv == 2)
                {
                    if (type == "5")
                        ds_grid_set(lvSub, xx, yy, 107);
                    else if (type == "7")
                        ds_grid_set(lvSub, xx, yy, 105);
                }
                else if (lv == 3)
                {
                    if (type == "0")
                    {
                        ds_grid_set(lvSub, xx - 1, yy, 100);
                        ds_grid_set(lvSub, xx, yy, 10);
                    }
                }
                else if (lv == 4)
                {
                    if (type == "5")
                        ds_grid_set(lvSub, xx, yy, 107);
                    else if (type == "7")
                        ds_grid_set(lvSub, xx, yy, 105);
                }
                else if (lv == 5)
                {
                    if (type == "0")
                    {
                        ds_grid_set(lvSub, xx - 1, yy, 100);
                        ds_grid_set(lvSub, xx, yy, 10);
                    }
                    
                    if (type == "1")
                    {
                        ds_grid_set(lvSub, xx - 1, yy, 101);
                        ds_grid_set(lvSub, xx, yy, 10);
                    }
                    
                    if (type == "2")
                    {
                        ds_grid_set(lvSub, xx - 1, yy, 102);
                        ds_grid_set(lvSub, xx, yy, 10);
                    }
                    
                    if (type == "3")
                    {
                        ds_grid_set(lvSub, xx - 1, yy, 103);
                        ds_grid_set(lvSub, xx, yy, 10);
                    }
                    
                    if (type == "4")
                    {
                        ds_grid_set(lvSub, xx - 1, yy, 104);
                        ds_grid_set(lvSub, xx, yy, 10);
                    }
                    
                    if (type == "5")
                    {
                        ds_grid_set(lvSub, xx - 1, yy, 107);
                        ds_grid_set(lvSub, xx, yy, 10);
                    }
                    
                    if (type == "6")
                    {
                        ds_grid_set(lvSub, xx - 1, yy, 106);
                        ds_grid_set(lvSub, xx, yy, 10);
                    }
                    
                    if (type == "7")
                    {
                        ds_grid_set(lvSub, xx - 1, yy, 105);
                        ds_grid_set(lvSub, xx, yy, 10);
                    }
                    
                    if (type == "8")
                    {
                        ds_grid_set(lvSub, xx - 1, yy, 108);
                        ds_grid_set(lvSub, xx, yy, 10);
                    }
                    
                    if (type == "9")
                    {
                        ds_grid_set(lvSub, xx - 1, yy, 109);
                        ds_grid_set(lvSub, xx, yy, 10);
                    }
                }
                else if (lv == 6)
                {
                    if (type == "0")
                    {
                        ds_grid_set(lvSub, xx - 1, yy, 100);
                        ds_grid_set(lvSub, xx, yy, 10);
                    }
                    
                    if (type == "7")
                    {
                        ds_grid_set(lvSub, xx - 1, yy, 107);
                        ds_grid_set(lvSub, xx, yy, 10);
                    }
                    
                    if (type == "8")
                    {
                        ds_grid_set(lvSub, xx - 1, yy, 108);
                        ds_grid_set(lvSub, xx, yy, 10);
                    }
                }
            }
        }
        
        lvSiz += subWidth;
    }
    
    tSkip[lvSiz][14] = false;
    
    for (var i = 0; i < lvSiz; i++)
    {
        for (var j = 0; j < 14; j++)
        {
            tSkip[i][j] = false;
            var type = ds_grid_get(lvSub, i, j);
            
            if (type == 1)
            {
                if (ds_grid_get(lvSub, i, max(0, j - 1)) == 10)
                    ds_grid_set(lvSub, i, j - 1, 11);
                else if (ds_grid_get(lvSub, i, min(13, j + 1)) == 10)
                    ds_grid_set(lvSub, i, j + 1, 12);
            }
        }
    }
    
    for (var i = 0; i < lvSiz; i++)
    {
        for (var j = 0; j < 14; j++)
        {
            var type = ds_grid_get(lvSub, i, j);
            var xx = i * 16;
            var yy = ycave + (j * 16);
            scr38_lvGenTile(lvSub, i, j, xtile, ytile, type, ycave, lvSiz, 14, tSkip);
            
            if (type == 1)
            {
                instance_create(xx, yy, oBlockSq);
            }
            else if (type == 5)
            {
                instance_create(xx, yy, oCliff);
            }
            else if (type == 8)
            {
                if (ds_grid_get(lvSub, i, j - 1) != 8)
                    instance_create(xx, yy, oCliff);
            }
            else if (type == 50)
            {
                var door = instance_create(xx, yy, o38_DoorZoom);
                door.type = 0;
                
                if (_caveNumber == 0)
                {
                    door.active = false;
                    door.image_index = 1;
                }
                
                if (_caveType == CAVE_STAR || _caveType == CAVE_SMALL)
                    instance_create(-64, ycave + 108, o38_eeHunter);
            }
            else if (type == 51)
            {
                var door = instance_create(xx, yy, o38_DoorZoom);
                door.type = 1;
                
                if (_caveType == CAVE_STAR)
                {
                    var item = instance_create(xx - 24, yy + 24, o38_Item);
                    item.num = ITEM_FUEL_REFILL_NORMAL;
                    item.image_index = itemImg[ITEM_FUEL_REFILL_NORMAL];
                }
            }
            else
            {
                if (type == 160)
                {
                    if (scrIRandomRange(0, 5) == 0)
                        instance_create(xx + 8, yy, o38_Barrel);
                }
                
                if (type == 200)
                {
                    with (instance_create(xx + 8, yy + 8, o38_BlockFragile))
                    {
                        sprite_index = s38_BlockFragileB;
                        coinValue = scrChoose(0, 1);
                    }
                }
                else if (_caveType > 1)
                {
                }
                else if (type == 60)
                {
                    instance_create(xx + 8, yy, o38_Chest);
                }
                else if (type == 210)
                {
                    instance_create(xx, yy, oBlockSq);
                    scr38_lvGenTileAdd(bg38_UFO_II, xtile + 48, ytile + 80, 16, 16, xx, yy, 95);
                }
                else if (type == 211)
                {
                    instance_create(xx, yy, oBlockSq);
                    scr38_lvGenTileAdd(bg38_UFO_II, xtile + 48, ytile + 96, 16, 16, xx, yy, 95);
                }
                else if (type == 150)
                {
                    instance_create(xx, yy, o38_OrbMachine);
                    var item = instance_create(xx - 64, yy + 48, o38_Item);
                    item.num = ITEM_FUEL_REFILL_BIG;
                    item.image_index = itemImg[ITEM_FUEL_REFILL_BIG];
                }
                else
                {
                    if (lv == 0)
                    {
                        if (type == 100)
                        {
                            instance_create(xx, yy, o38_eeJumperSPoint);
                            
                            if (!instance_exists(o38_eeJumperSpawner))
                                instance_create(0, 0, o38_eeJumperSpawner);
                            
                            continue;
                        }
                        
                        if (type == 101)
                        {
                            instance_create(xx, yy, o38_eeSlimerSpawner);
                            continue;
                        }
                        
                        if (type == 102)
                        {
                            instance_create(xx + 8, yy + 8, o38_eeCeiler);
                            continue;
                        }
                        
                        if (type == 103)
                        {
                            instance_create(xx + 16, yy + 8, o38_eeScorp);
                            continue;
                        }
                        
                        if (type == 104)
                        {
                            instance_create(xx, yy, o38_eeGhorbSpawner);
                            continue;
                        }
                    }
                    else if (lv == 1)
                    {
                        if (type == 100)
                        {
                            instance_create(xx, yy, o38_eeJumperSPoint);
                            
                            if (!instance_exists(o38_eeJumperSpawner))
                                instance_create(0, 0, o38_eeJumperSpawner);
                            
                            continue;
                        }
                        
                        if (type == 101)
                        {
                            instance_create(xx + 16, yy + 8, o38_eeScorp);
                            continue;
                        }
                        
                        if (type == 102)
                        {
                            instance_create(xx, yy, o38_eeCocoon);
                            continue;
                        }
                        
                        if (type == 103)
                        {
                            if (scrIRandomRange(0, 3) == 0)
                                instance_create(xx + 8, yy + 8, o38_eeBuggerEgg);
                            
                            continue;
                        }
                        
                        if (type == 104)
                        {
                            instance_create(xx, yy, o38_eeSkulltet);
                            continue;
                        }
                        
                        if (type >= 105 && type <= 108)
                        {
                            var bug = instance_create(xx, yy, o38_eeBuggerSPoint);
                            bug.dir = (type - 105) * 90;
                            
                            if (!instance_exists(o38_eeBuggerSpawner))
                                instance_create(0, 0, o38_eeBuggerSpawner);
                            
                            continue;
                        }
                    }
                    else if (lv == 2)
                    {
                        if (type == 100)
                        {
                            instance_create(xx, yy, o38_eeRunnerSPoint);
                            
                            if (!instance_exists(o38_eeRunnerSpawner))
                                instance_create(0, 0, o38_eeRunnerSpawner);
                            
                            continue;
                        }
                        
                        if (type == 101)
                        {
                            instance_create(xx, yy, o38_eeSlimerSpawner);
                            continue;
                        }
                        
                        if (type == 102)
                        {
                            if (scrIRandomRange(0, 3) == 0)
                                instance_create(xx + 8, yy + 8, o38_eeMine);
                            
                            continue;
                        }
                        
                        if (type == 103)
                        {
                            instance_create(xx, yy, o38_eeAxer);
                            continue;
                        }
                        
                        if (type == 104)
                        {
                            instance_create(xx, yy, o38_eeSkulltet);
                            continue;
                        }
                        
                        if (type >= 105 && type <= 108)
                        {
                            var thrust = instance_create(xx, yy, o38_Thruster);
                            thrust.dir = (type - 105) * 90;
                            continue;
                        }
                    }
                    else if (lv == 3)
                    {
                        if (type == 100)
                        {
                            instance_create(xx, yy, o38_eeAirbotSPoint);
                            
                            if (!instance_exists(o38_eeAirbotSpawner))
                                instance_create(0, 0, o38_eeAirbotSpawner);
                            
                            continue;
                        }
                        
                        if (type == 101)
                        {
                            if (scrIRandomRange(0, 1) == 0)
                                instance_create(xx + 8, yy, o38_eeRandar);
                            
                            continue;
                        }
                        
                        if (type == 103)
                        {
                            instance_create(xx + 8, yy + 8, o38_eeCtankep);
                            continue;
                        }
                        
                        if (type == 104)
                        {
                            instance_create(xx, yy, o38_eeRunnerSPoint);
                            
                            if (!instance_exists(o38_eeRunnerSpawner))
                                instance_create(0, 0, o38_eeRunnerSpawner);
                            
                            continue;
                        }
                        
                        if (type == 105)
                        {
                            instance_create(xx, yy, o38_ZapperCore);
                            continue;
                        }
                        
                        if (type == 106)
                        {
                            instance_create(xx, yy, o38_ZapperLine);
                            continue;
                        }
                    }
                    else if (lv == 4)
                    {
                        if (type == 100)
                        {
                            instance_create(xx, yy, o38_eeAxer);
                            continue;
                        }
                        
                        if (type == 101)
                        {
                            instance_create(xx, yy, o38_eeUrt);
                            continue;
                        }
                        
                        if (type == 102)
                        {
                            instance_create(xx, yy, o38_Acidpit);
                            
                            if (!instance_exists(o38_eeGooperSpawner))
                                instance_create(0, 0, o38_eeGooperSpawner);
                            
                            continue;
                        }
                        
                        if (type == 103)
                        {
                            if (scrIRandomRange(0, 3) == 0)
                                instance_create(xx + 8, yy + 8, o38_eeBuggerEgg);
                            
                            continue;
                        }
                        
                        if (type == 104)
                        {
                            instance_create(xx + 8, yy + 8, o38_eeCtankep);
                            continue;
                        }
                        
                        if (type >= 105 && type <= 108)
                        {
                            var bug = instance_create(xx, yy, o38_eeBuggerSPoint);
                            bug.dir = (type - 105) * 90;
                            
                            if (!instance_exists(o38_eeBuggerSpawner))
                                instance_create(0, 0, o38_eeBuggerSpawner);
                            
                            continue;
                        }
                    }
                    else if (lv == 5)
                    {
                        if (type == 100)
                        {
                            instance_create(xx, yy, o38_eeAirbotSPoint);
                            
                            if (!instance_exists(o38_eeAirbotSpawner))
                                instance_create(0, 0, o38_eeAirbotSpawner);
                            
                            continue;
                        }
                        
                        if (type == 101)
                        {
                            instance_create(xx, yy, o38_eeCocoon);
                            continue;
                        }
                        
                        if (type == 102)
                        {
                            instance_create(xx, yy, o38_eeTeleghostSPoint);
                            
                            if (!instance_exists(o38_eeTeleghostSpawner))
                                instance_create(0, 0, o38_eeTeleghostSpawner);
                            
                            continue;
                        }
                        
                        if (type == 103)
                        {
                            if (scrIRandomRange(0, 2) == 0)
                                instance_create(xx + 16, yy, o38_eeSpewer);
                            
                            continue;
                        }
                        
                        if (type == 104)
                        {
                            instance_create(xx + 16, yy + 16, o38_Firespinner);
                            continue;
                        }
                        
                        if (type == 105)
                        {
                            var ele = instance_create(xx, yy, o38_Elevator);
                            ele.dir = 0;
                            continue;
                        }
                        
                        if (type == 106)
                        {
                            var ele = instance_create(xx, yy, o38_Elevator);
                            ele.dir = 90;
                            continue;
                        }
                        
                        if (type == 107)
                        {
                            var ele = instance_create(xx, yy, o38_Elevator);
                            ele.dir = 180;
                            continue;
                        }
                        
                        if (type == 108)
                        {
                            var ele = instance_create(xx, yy, o38_Elevator);
                            ele.dir = 270;
                            continue;
                        }
                        
                        if (type == 109)
                        {
                            instance_create(xx, yy, o38_ElevatorStop);
                            continue;
                        }
                    }
                    else if (lv == 6)
                    {
                        if (type == 100)
                        {
                            if (scrIRandomRange(0, 2) == 0)
                                instance_create(xx + 16, yy, o38_eeSpewer);
                            
                            continue;
                        }
                        
                        if (type == 101)
                        {
                            instance_create(xx, yy, o38_eeJumperSPoint);
                            
                            if (!instance_exists(o38_eeJumperSpawner))
                                instance_create(0, 0, o38_eeJumperSpawner);
                            
                            continue;
                        }
                        
                        if (type == 102)
                        {
                            instance_create(xx + 8, yy + 8, o38_eeCtankep);
                            continue;
                        }
                        
                        if (type == 103)
                        {
                            instance_create(xx + 8, yy + 16, o38_eeBotlorTop);
                            continue;
                        }
                        
                        if (type == 105)
                        {
                            instance_create(xx, yy, o38_ZapperCore);
                            continue;
                        }
                        
                        if (type == 106)
                        {
                            instance_create(xx, yy, o38_ZapperLine);
                            continue;
                        }
                        
                        if (type == 107)
                        {
                            var jel = instance_create(xx, yy, o38_eeJelborSPoint);
                            jel.dir = 90;
                            
                            if (!instance_exists(o38_eeJelborSpawner))
                                instance_create(0, 0, o38_eeJelborSpawner);
                            
                            continue;
                        }
                        
                        if (type == 108)
                        {
                            var jel = instance_create(xx, yy, o38_eeJelborSPoint);
                            jel.dir = 270;
                            
                            if (!instance_exists(o38_eeJelborSpawner))
                                instance_create(0, 0, o38_eeJelborSpawner);
                            
                            continue;
                        }
                    }
                    
                    if (type == 109)
                    {
                        instance_create(xx + 24, yy + 16, o38_eeRotondo);
                    }
                    else
                    {
                    }
                }
            }
        }
    }
    
    switch (_caveType)
    {
        case CAVE_NPC:
            if (gantlet)
            {
                instance_create(0, ycave, o38_eeGwormSpawner);
                break;
            }
            
            var npc = instance_create(0, ycave, o38_NPC);
            var _lv = global.g38_level;
            
            if (_lv == 0)
                npc.num = scrChoose(10, 11, 12);
            else if (_lv == 1)
                npc.num = scrChoose(3, 3, 13, 14);
            else if (_lv == 2)
                npc.num = 20;
            else if (_lv == 3)
                npc.num = scrChoose(8, 8, 21, 22);
            else if (_lv == 4)
                npc.num = scrChoose(3, 3, 30, 31);
            else if (_lv == 5)
                npc.num = scrChoose(32, 33);
            else if (_lv == 6)
                npc.num = scrChoose(40, 41, 42);
            else if (_lv == 7)
                npc.num = scrChoose(3, 3, 43, 44);
            else if (_lv == 8)
                npc.num = 50;
            else if (_lv == 9)
                npc.num = scrChoose(51, 52, 53);
            else if (_lv == 10)
                npc.num = 60;
            else if (_lv == 11)
                npc.num = scrChoose(9, 9, 61, 62);
            else if (_lv == 12)
                npc.num = 70;
            else if (_lv == 13)
                npc.num = scrChoose(3, 3, 71, 72);
            
            if (npc.num == 3)
                caveBGM[_caveNumber] = bgm38_rest;
            
            break;
        
        case CAVE_SHOP:
            caveBGM[_caveNumber] = bgm38_shop;
            var npc = instance_create(0, ycave, o38_NPC);
            var npcType;
            
            if (global.g38_shopRand == 0)
            {
                npcType = scrChoose(1, 2, 3);
                global.g38_shopRand = npcType;
            }
            else if (global.g38_shopRand < 10)
            {
                if (global.g38_shopRand == 1)
                    npcType = scrChoose(2, 3);
                else if (global.g38_shopRand == 2)
                    npcType = scrChoose(1, 3);
                else
                    npcType = scrChoose(1, 2);
                
                global.g38_shopRand += (npcType * 10);
            }
            else
            {
                if (global.g38_shopRand == 12 || global.g38_shopRand == 21)
                    npcType = 3;
                else if (global.g38_shopRand == 13 || global.g38_shopRand == 31)
                    npcType = 2;
                else
                    npcType = 1;
                
                global.g38_shopRand = 0;
            }
            
            npc.num = npcType - 1;
            break;
        
        case CAVE_SAGE:
            var npc = instance_create(0, ycave, o38_NPC);
            
            if (global.g38_level == 1 || (global.g38_level == 3 && global.g38_sagePath[0] == 0) || (global.g38_level == 5 && global.g38_sagePath[0] == 1) || (global.g38_level == 7 && global.g38_sagePath[1] == 0) || (global.g38_level == 9 && global.g38_sagePath[1] == 1) || (global.g38_level == 11 && global.g38_sagePath[1] == 2))
            {
                npc.num = 5;
            }
            else if (global.g38_level == 13 && global.g38_item[ITEM_SCROLL] == 3)
            {
                npc.num = 7;
                var door = instance_create(256, ycave + 144, o38_DoorZoom);
                door.type = 9;
            }
            else
            {
                npc.num = 6;
            }
            
            break;
        
        case CAVE_SHORTCUT:
            var door = instance_create(288, ycave + 128, o38_DoorZoom);
            door.type = 9;
            break;
        
        case CAVE_SWITCH:
            instance_create(224, ycave + 160, o38_Switch);
            break;
        
        case CAVE_MEGA_STORE:
            caveBGM[_caveNumber] = bgm38_shop;
            var npc = instance_create(0, ycave, o38_NPC);
            npc.num = 4;
            break;
        
        case CAVE_ITEM_BUFFET:
            var npc = instance_create(0, ycave, o38_NPC);
            npc.num = 34;
            break;
    }
    
    caveType[_caveNumber] = _caveType;
    caveWidth[_caveNumber] = lvSiz * 16;
    ds_grid_destroy(lvSub);
}
