function scr35_SaveGame(arg0)
{
    if (arg0 == 99)
    {
        with (o35_Game)
        {
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, -1);
            scrSetGoal(global.GARDEN_WIN, -1);
        }
        
        return false;
    }
    else if (arg0 == 0)
    {
        with (o35_Game)
        {
            if (currentFloor == 0)
            {
                scrWriteReal("skip_intro", true);
                return true;
            }
            
            if (gameState != UnknownEnum.Value_m99 && descending == -1)
            {
                scrWriteReal("current_floor", currentFloor);
                scrWriteReal("deepest_floor", global.deepestFloor);
                scrWriteReal("hpMax", hpMax);
                scrWriteReal("mpMax", mpMax);
                scrWriteReal("stamMax", stamMax);
                scrWriteReal("STR", statSTR);
                scrWriteReal("CON", statCON);
                scrWriteReal("WIS", statWIS);
                scrWriteReal("inv_size", maxInventory);
                scrWriteReal("keys", keyCount);
                var _inv = ds_map_find_value(myInventory, "ITEM_LIST");
                
                for (var i = 0; i < 12; i++)
                {
                    if (i < ds_list_size(_inv))
                        scrWriteReal(scrStringFormat("inv_item_{}", i), ds_list_find_value(_inv, i));
                    else
                        scrWriteReal(scrStringFormat("inv_item_{}", i), -1);
                }
                
                var _eq = ds_map_find_value(myInventory, "EQUIPPED_SELECTION");
                scrWriteReal("inv_equip_slot_1", _eq[0]);
                scrWriteReal("inv_equip_slot_2", _eq[1]);
                scrWriteReal("inv_equip_slot_3", _eq[2]);
                scrWriteReal("inv_equip_slot_4", _eq[3]);
                scrWriteReal("inv_equip_weap", ds_map_find_value(myInventory, "WEAPON"));
                scrWriteReal("inv_equip_armr", ds_map_find_value(myInventory, "ARMOR"));
                scrWriteReal("inv_equip_shld", ds_map_find_value(myInventory, "SHIELD"));
                scrWriteReal("inv_equip_accs", ds_map_find_value(myInventory, "ACCESSORY"));
                scrWriteReal("red_knight_count", redKnightEncounters);
                scrWriteReal("red_knight_anger", redKnightAngered);
                scrWriteReal("red_knight_favor", redKnightFavor);
                scrWriteReal("quest_val_1", starSwordKnown);
                scrWriteReal("quest_val_2", zweihanderGifted);
                scrWriteReal("quest_val_3", redCoinReceived);
                scrWriteReal("quest_val_4", isHonorable);
            }
            
            if (finalBoss)
            {
                if (global.totalTurnCount < global.lowestTurnCount)
                {
                    global.lowestTurnCount = global.totalTurnCount;
                    scrWriteReal("turn_count_lowest", global.totalTurnCount);
                }
            }
            
            global.totalFightCount += fightCount;
            fightCount = 0;
            global.totalDeathCount += deathCount;
            deathCount = 0;
            scrWriteReal("total_battles", global.totalFightCount);
            scrWriteReal("total_deaths", global.totalDeathCount);
            scrWriteReal("turn_count", global.totalTurnCount);
            scrWriteReal("secret1", secret1);
            scrWriteReal("secret2", secret2);
            scrWriteReal("secret3", secret3);
            scrWriteReal("secret4", secret4);
            scrSetRecord(false, global.deepestFloor);
            scrSetRecord(true, global.lowestTurnCount);
            scrSetDetail(1, global.totalFightCount);
            scrSetDetail(2, global.totalDeathCount);
            scrSetDetail(3, string(secret1 + secret2 + secret3 + secret4) + "/4");
        }
        
        return true;
    }
    else
    {
        trace("LOADING GAME", room_get_name(room));
        var skipIntro = scrReadReal("skip_intro", false);
        
        if (skipIntro)
        {
            with (oCutsceneControl)
                instance_destroy();
        }
        
        with (o35_Game)
        {
            currentFloor = scrReadReal("current_floor", 0);
            global.deepestFloor = scrReadReal("deepest_floor", 0);
            statSTR = scrReadReal("STR", 5 - (5 * (global.cheatID == 2)));
            statCON = scrReadReal("CON", 5);
            statWIS = scrReadReal("WIS", 5 + (10 * (global.cheatID == 2)));
            
            if (global.cheatID == 2)
                hpMax = scrReadReal("hpMax", 32);
            else
                hpMax = scrReadReal("hpMax", 64);
            
            mpMax = scrReadReal("mpMax", 32 + ((statWIS - 5) * 5));
            stamMax = scrReadReal("stamMax", 32 + ((statCON - 5) * 5));
            maxInventory = scrReadReal("inv_size", 9);
            keyCount = scrReadReal("keys", 0);
            var _inv = ds_map_find_value(myInventory, "ITEM_LIST");
            ds_list_clear(_inv);
            
            for (var i = 0; i < 12; i++)
            {
                var _l = scrReadReal(scrStringFormat("inv_item_{}", i), -1);
                
                if (_l != -1)
                    ds_list_add(_inv, _l);
            }
            
            var _eq = ds_map_find_value(myInventory, "EQUIPPED_SELECTION");
            
            if (global.cheatID == 0)
            {
                _eq[0] = scrReadReal("inv_equip_slot_1", 0);
                _eq[1] = scrReadReal("inv_equip_slot_2", 1);
                _eq[2] = scrReadReal("inv_equip_slot_3", 2);
                _eq[3] = scrReadReal("inv_equip_slot_4", -1);
                ds_map_replace(myInventory, "EQUIPPED_SELECTION", _eq);
                ds_map_replace(myInventory, "WEAPON", scrReadReal("inv_equip_weap", UnknownEnum.Value_0));
                ds_map_replace(myInventory, "ARMOR", scrReadReal("inv_equip_armr", UnknownEnum.Value_14));
                ds_map_replace(myInventory, "SHIELD", scrReadReal("inv_equip_shld", UnknownEnum.Value_26));
                ds_map_replace(myInventory, "ACCESSORY", scrReadReal("inv_equip_accs", -1));
            }
            else if (global.cheatID == 1)
            {
                _eq[0] = scrReadReal("inv_equip_slot_1", -1);
                _eq[1] = scrReadReal("inv_equip_slot_2", -1);
                _eq[2] = scrReadReal("inv_equip_slot_3", -1);
                _eq[3] = scrReadReal("inv_equip_slot_4", -1);
                ds_map_replace(myInventory, "EQUIPPED_SELECTION", _eq);
                ds_map_replace(myInventory, "WEAPON", scrReadReal("inv_equip_weap", -1));
                ds_map_replace(myInventory, "ARMOR", scrReadReal("inv_equip_armr", -1));
                ds_map_replace(myInventory, "SHIELD", scrReadReal("inv_equip_shld", -1));
                ds_map_replace(myInventory, "ACCESSORY", scrReadReal("inv_equip_accs", -1));
            }
            else if (global.cheatID == 2)
            {
                _eq[0] = scrReadReal("inv_equip_slot_1", 0);
                _eq[1] = scrReadReal("inv_equip_slot_2", 1);
                _eq[2] = scrReadReal("inv_equip_slot_3", -1);
                _eq[3] = scrReadReal("inv_equip_slot_4", -1);
                ds_map_replace(myInventory, "EQUIPPED_SELECTION", _eq);
                ds_map_replace(myInventory, "WEAPON", scrReadReal("inv_equip_weap", UnknownEnum.Value_0));
                ds_map_replace(myInventory, "ARMOR", scrReadReal("inv_equip_armr", UnknownEnum.Value_17));
                ds_map_replace(myInventory, "SHIELD", scrReadReal("inv_equip_shld", -1));
                ds_map_replace(myInventory, "ACCESSORY", scrReadReal("inv_equip_accs", -1));
            }
            
            redKnightEncounters = scrReadReal("red_knight_count", 0);
            redKnightAngered = scrReadReal("red_knight_anger", 0);
            redKnightFavor = scrReadReal("red_knight_favor", 0);
            starSwordKnown = scrReadReal("quest_val_1", false);
            zweihanderGifted = scrReadReal("quest_val_2", false);
            redCoinReceived = scrReadReal("quest_val_3", false);
            isHonorable = scrReadReal("quest_val_4", 0);
            
            if (currentFloor == 0)
            {
                if (ds_map_find_value(myInventory, "WEAPON") != -1)
                    ds_list_add(ds_map_find_value(myInventory, "ITEM_LIST"), ds_map_find_value(myInventory, "WEAPON"));
                
                if (ds_map_find_value(myInventory, "ARMOR") != -1)
                    ds_list_add(ds_map_find_value(myInventory, "ITEM_LIST"), ds_map_find_value(myInventory, "ARMOR"));
                
                if (ds_map_find_value(myInventory, "SHIELD") != -1)
                    ds_list_add(ds_map_find_value(myInventory, "ITEM_LIST"), ds_map_find_value(myInventory, "SHIELD"));
                
                doIntroCutscene = !scrReadNewGameStatus();
                isLoaded = false;
            }
            else
            {
                if (currentFloor == 1)
                    isLoaded = false;
                else
                    isLoaded = true;
                
                doIntroCutscene = false;
            }
            
            global.totalFightCount = scrReadReal("total_battles", 0);
            global.totalDeathCount = scrReadReal("total_deaths", 0);
            global.totalTurnCount = scrReadReal("turn_count", 0);
            global.lowestTurnCount = scrReadRealManual(0, "postGoldRecord" + string(global.currGameID), 99999999);
            secret1 = scrReadReal("secret1", 0);
            secret2 = scrReadReal("secret2", 0);
            secret3 = scrReadReal("secret3", 0);
            secret4 = scrReadReal("secret4", 0);
            
            if (scr35_PlayerHasItem(UnknownEnum.Value_40))
            {
                gemCount = 1;
                scr35_PlayerHasItem(UnknownEnum.Value_40, -1, 1);
            }
        }
    }
    
    return false;
}

enum UnknownEnum
{
    Value_m99 = -99,
    Value_0 = 0,
    Value_14 = 14,
    Value_17 = 17,
    Value_26 = 26,
    Value_40 = 40
}
