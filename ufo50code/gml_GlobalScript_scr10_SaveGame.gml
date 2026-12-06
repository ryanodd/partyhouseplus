function scr10_SaveGame(arg0)
{
    if (arg0 == 99)
    {
        with (o10_Game)
        {
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, -1);
            scrSetGoal(global.GARDEN_WIN, -1);
        }
        
        return false;
    }
    else if (arg0 == 0)
    {
        with (o10_Game)
        {
            var atBase = 0;
            
            with (o10_Base)
            {
                if (saveGame)
                    atBase = 1;
            }
            
            with (o10_Player)
            {
                if (state == -99)
                    atBase = -1;
            }
            
            with (o10_BossLight)
                atBase = 1;
            
            scrWriteReal("startBase", o10_Game.startBase);
            scrWriteReal("fuelTanksMax", o10_Game.fuelTanksMax);
            scrWriteReal("torpRange", o10_Game.torpRange);
            scrWriteReal("storyBeat", o10_Game.storyCurr);
            
            if (atBase == 1)
            {
                scrWriteReal("nautilusHP", ceil(max(o10_Game.nautilusHP, (o10_Game.nautilusHP > 0) * (o10_Game.nautilusHP_max / 3)) / 50) * 50);
                scrWriteReal("octoHP", ceil(max(o10_Game.octoHP, (o10_Game.octoHP > 0) * (o10_Game.octoHP_max / 3)) / 50) * 50);
                scrWriteReal("morayHP", ceil(max(o10_Game.morayHP, (o10_Game.morayHP > 0) * (o10_Game.morayHP_max / 3)) / 50) * 50);
                scrWriteReal("sharkHP", ceil(max(o10_Game.sharkHP, (o10_Game.sharkHP > 0) * (o10_Game.sharkHP_max / 3)) / 50) * 50);
                scrWriteReal("vampireHP", ceil(max(o10_Game.vampireHP, (o10_Game.vampireHP > 0) * (o10_Game.vampireHP_max / 3)) / 50) * 50);
                scrWriteReal("alienHP", ceil(max(o10_Game.alienHP, (o10_Game.alienHP > 0) * (o10_Game.alienHP_max / 3)) / 50) * 50);
                scrWriteReal("equip1", o10_Game.itemEquip[0]);
                scrWriteReal("equip2", o10_Game.itemEquip[1]);
                scrWriteReal("equip3", o10_Game.itemEquip[2]);
                scrWriteReal("equip4", o10_Game.itemEquip[3]);
                scrWriteReal("missileSys", o10_Game.missileSys);
                scrWriteReal("radarSys", o10_Game.radarSys);
                scrWriteReal("busterSys", o10_Game.busterSys);
                scrWriteReal("chargeSys", o10_Game.chargeSys);
                scrWriteReal("fuelSys", o10_Game.fuelSys);
                scrWriteReal("boostSys", o10_Game.boostSys);
                scrWriteReal("armorSys", o10_Game.armorSys);
                scrWriteReal("lightSys", o10_Game.lightSys);
                scrWriteReal("drillSys", o10_Game.drillSys);
                scrWriteReal("aimSys", o10_Game.aimSys);
                scrWriteReal("blocksBusted1", o10_Game.blocksBusted[0]);
                scrWriteReal("blocksBusted2", o10_Game.blocksBusted[1]);
                scrWriteReal("blocksBusted3", o10_Game.blocksBusted[2]);
                
                for (var i = 0; i < 20; i++)
                {
                    if (i < array_length(o10_Game.eggTempArea))
                        scrWriteReal($"eggTemp{i}", o10_Game.eggTempArea[i].item_id);
                    else
                        scrWriteReal($"eggTemp{i}", -1);
                }
                
                scrWriteReal("eggCount", o10_Game.collectedEggs);
                scrWriteReal("eggStored", o10_Game.eggStored);
            }
            
            if (o10_Game.state != -2)
            {
                scrWriteReal("bossWins", o10_Game.bossWins);
                scrWriteReal("itemCap", o10_Game.itemCapacity);
                scrWriteReal("HmissileSys", o10_Game.has_missileSys);
                scrWriteReal("HradarSys", o10_Game.has_radarSys);
                scrWriteReal("HbusterSys", o10_Game.has_busterSys);
                scrWriteReal("HchargeSys", o10_Game.has_chargeSys);
                scrWriteReal("HfuelSys", o10_Game.has_fuelSys);
                scrWriteReal("Harmor", o10_Game.has_armorSys);
                scrWriteReal("HboostSys", o10_Game.has_boostSys);
                scrWriteReal("Hlight", o10_Game.has_lightSys);
                scrWriteReal("Hdrill", o10_Game.has_drillSys);
                scrWriteReal("Haim", o10_Game.has_aimSys);
                scrWriteReal("returnCount", o10_Game.returnTrips);
                str = "";
                
                for (var i = 0; i < o10_Game.numFuel; i++)
                    str += string(o10_Game.powFuel[i]);
                
                scrWriteString("fuelStr", str);
                str = "";
                
                for (var i = 0; i < o10_Game.numTorpedo; i++)
                    str += string(o10_Game.powTorpedo[i]);
                
                scrWriteString("torpedoStr", str);
                
                for (var i = 0; i < 300; i++)
                    scrWriteReal($"itemsCollected{i}", itemsCollected[i]);
            }
            else
            {
                for (var i = 0; i < 300; i++)
                {
                    if (itemsCollected[i] == 3 || itemsCollected[i] == 2 || itemsCollected[i] == 0)
                        scrWriteReal($"itemsCollected{i}", itemsCollected[i]);
                }
                
                for (var i = 0; i < 20; i++)
                    scrWriteReal($"eggTemp{i}", -1);
                
                scrWriteReal("eggCount", o10_Game.collectedEggs);
                scrWriteReal("eggStored", 0);
            }
            
            var percentCompletion = 0;
            percentCompletion += (fuelTanksMax - 4);
            percentCompletion += torpRange;
            percentCompletion += collectedEggs;
            percentCompletion += (3 * bossWins);
            
            if (scrReadWinStatus(global.GOLD_WIN))
                percentCompletion += 5;
            
            percentCompletion += (2 * has_missileSys);
            percentCompletion += (2 * has_radarSys);
            percentCompletion += (2 * has_busterSys);
            percentCompletion += (2 * has_chargeSys);
            percentCompletion += (2 * has_fuelSys);
            percentCompletion += (2 * has_armorSys);
            percentCompletion += (2 * has_boostSys);
            percentCompletion += (2 * has_lightSys);
            percentCompletion += (2 * has_drillSys);
            percentCompletion += (2 * has_aimSys);
            scrSetRecord(false, percentCompletion);
            scrSetRecord(true, percentCompletion);
            scrSetDetail(1, string(fuelTanksMax - 4) + "/20");
            scrSetDetail(2, string(torpRange) + "/20");
            scrSetDetail(3, string(collectedEggs) + "/20");
            scrSetDetail(4, "");
            return true;
        }
    }
    else if (arg0 == 1)
    {
        with (o10_Game)
        {
            var atBase = 0;
            
            if (room == rm10_SubHunt && roomPrev == rm10_SubHunt)
                atBase = 1;
            
            with (o10_BossLight)
                atBase = 1;
            
            saveGameExists = scrReadSaveStatus();
            scrWriteReal("doIntro", false);
            
            if (atBase && global.cheatID == 0)
            {
                o10_Game.startBase = scrReadReal("startBase", 0);
                o10_Game.storyCurr = scrReadReal("storyBeat", UnknownEnum.Value_1);
                o10_Game.fuelTanksMax = scrReadReal("fuelTanksMax", 4);
                o10_Game.torpRange = scrReadReal("torpRange", 0);
                o10_Game.nautilusHP = scrReadReal("nautilusHP", o10_Game.nautilusHP_max);
                o10_Game.octoHP = scrReadReal("octoHP", o10_Game.octoHP_max);
                o10_Game.morayHP = scrReadReal("morayHP", o10_Game.morayHP_max);
                o10_Game.sharkHP = scrReadReal("sharkHP", o10_Game.sharkHP_max);
                o10_Game.vampireHP = scrReadReal("vampireHP", o10_Game.vampireHP_max);
                o10_Game.alienHP = scrReadReal("alienHP", o10_Game.alienHP_max);
                o10_Game.itemEquip[0] = scrReadReal("equip1", -1);
                o10_Game.itemEquip[1] = scrReadReal("equip2", -1);
                o10_Game.itemEquip[2] = scrReadReal("equip3", -1);
                o10_Game.itemEquip[3] = scrReadReal("equip4", -1);
                o10_Game.blocksBusted[0] = scrReadReal("blocksBusted1", 0);
                o10_Game.blocksBusted[1] = scrReadReal("blocksBusted2", 0);
                o10_Game.blocksBusted[2] = scrReadReal("blocksBusted3", 0);
                o10_Game.bossWins = scrReadReal("bossWins", 0);
                o10_Game.itemCapacity = scrReadReal("itemCap", 2);
                o10_Game.missileSys = scrReadReal("missileSys", 0);
                o10_Game.radarSys = scrReadReal("radarSys", 0);
                o10_Game.busterSys = scrReadReal("busterSys", 0);
                o10_Game.chargeSys = scrReadReal("chargeSys", 0);
                o10_Game.fuelSys = scrReadReal("fuelSys", 0);
                o10_Game.boostSys = scrReadReal("boostSys", 0);
                o10_Game.armorSys = scrReadReal("armorSys", 0);
                o10_Game.lightSys = scrReadReal("lightSys", 0);
                o10_Game.drillSys = scrReadReal("drillSys", 0);
                o10_Game.aimSys = scrReadReal("aimSys", 0);
                o10_Game.has_missileSys = scrReadReal("HmissileSys", 0);
                o10_Game.has_radarSys = scrReadReal("HradarSys", 0);
                o10_Game.has_busterSys = scrReadReal("HbusterSys", 0);
                o10_Game.has_chargeSys = scrReadReal("HchargeSys", 0);
                o10_Game.has_fuelSys = scrReadReal("HfuelSys", 0);
                o10_Game.has_armorSys = scrReadReal("Harmor", 0);
                o10_Game.has_boostSys = scrReadReal("HboostSys", 0);
                o10_Game.has_lightSys = scrReadReal("Hlight", 0);
                o10_Game.has_drillSys = scrReadReal("Hdrill", 0);
                o10_Game.has_aimSys = scrReadReal("Haim", 0);
                o10_Game.eggStored = scrReadReal("eggStored", 0);
                o10_Game.collectedEggs = scrReadReal("eggCount", 0);
                o10_Game.armor = scrReadReal("armor", 0);
                str = scrReadString("fuelStr", "00000000000000000000");
                
                for (var i = 0; i < o10_Game.numFuel; i++)
                    powFuel[i] = real(string_char_at(str, i + 1));
                
                str = scrReadString("torpedoStr", "0000000000");
                
                for (var i = 0; i < o10_Game.numTorpedo; i++)
                    powTorpedo[i] = real(string_char_at(str, i + 1));
                
                for (var i = 0; i < 20; i++)
                {
                    var _egg_id = scrReadReal($"eggTemp{i}", -1);
                    
                    if (_egg_id != -1)
                    {
                        o10_Game.eggTempArea[i] = 
                        {
                            item_type: UnknownEnum.Value_14,
                            item_id: _egg_id,
                            x: -16,
                            y: -16
                        };
                    }
                }
            }
            
            with (o10_FishMom)
            {
                if (o10_Game.collectedEggs > 0)
                    dialog_moment = 7;
                else if (o10_Game.collectedEggs > 0)
                    dialog_moment = -1;
            }
            
            for (var i = 0; i < 300; i++)
                itemsCollected[i] = scrReadReal($"itemsCollected{i}", itemsCollected[i]);
            
            return true;
        }
    }
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_14 = 14
}
