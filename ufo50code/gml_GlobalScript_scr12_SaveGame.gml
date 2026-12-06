function scr12_SaveGame(arg0)
{
    if (arg0 == 99)
    {
        with (o12__Game)
        {
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, -1);
            scrSetGoal(global.GARDEN_WIN, -1);
        }
        
        return false;
    }
    else if (arg0 == 0)
    {
        with (o12__Game)
        {
            scrWriteReal("area", area);
            scrWriteReal("areaX", areaX);
            scrWriteReal("areaY", areaY);
            scrWriteReal("areaWidth", areaWidth);
            scrWriteReal("areaHeight", areaHeight);
            scrWriteReal("lastChurch", lastChurch);
            scrWriteReal("story", story);
            scrWriteReal("storyZad", storyZad);
            scrWriteReal("storyHornHead", storyHornHead);
            scrWriteReal("storyThunderbird", storyThunderbird);
            scrWriteReal("storySam", storySam);
            scrWriteReal("storyRobbers", storyRobbers);
            scrWriteReal("storyFort", storyFort);
            scrWriteReal("storyHorse", storyHorse);
            scrWriteReal("storyBetty", storyBetty);
            scrWriteReal("storyObelisk1", storyObelisk1);
            scrWriteReal("storyObelisk2", storyObelisk2);
            scrWriteReal("storyObelisk3", storyObelisk3);
            scrWriteReal("storyGunsmith", storyGunsmith);
            scrWriteReal("storyBull", storyBull);
            scrWriteReal("storySmoke", storySmoke);
            scrWriteReal("storyDoc", storyDoc);
            scrWriteReal("storyLee", storyLee);
            scrWriteReal("storyMaria", storyMaria);
            scrWriteReal("storyPearl", storyPearl);
            scrWriteReal("storyAnne", storyAnne);
            scrWriteReal("storyRusty", storyRusty);
            scrWriteReal("storyLever1", storyLever1);
            scrWriteReal("storyLever2", storyLever2);
            scrWriteReal("storyLever3", storyLever3);
            scrWriteReal("storyLever4", storyLever4);
            scrWriteReal("storyLever5", storyLever5);
            scrWriteReal("storyLever6", storyLever6);
            scrWriteReal("teeth", teeth);
            scrWriteReal("bankBalance", bankBalance);
            scrWriteReal("bankYield", bankYield);
            
            for (var i = 0; i < invMax; i++)
                scrWriteString("inv" + string(i), inv[i]);
            
            for (var i = 0; i < 300; i++)
                scrWriteReal("chests" + string(i), chests[i]);
            
            for (var i = 0; i < 11; i++)
                scrWriteReal("animals" + string(i), animals[i]);
            
            scrWriteReal("rideHorse", rideHorse);
            scrWriteReal("horseSteps", horseSteps);
            scrWriteReal("numPlayers", numPlayers);
            
            for (var i = 0; i < numPlayers; i++)
            {
                scrWriteReal("party" + string(i + 1) + "type", party[i].type);
                scrWriteReal("party" + string(i + 1) + "origType", party[i].origType);
                scrWriteString("party" + string(i + 1) + "name", party[i].name);
                scrWriteReal("party" + string(i + 1) + "x", party[i].x);
                scrWriteReal("party" + string(i + 1) + "y", party[i].y);
                scrWriteReal("party" + string(i + 1) + "level", party[i].level);
                scrWriteReal("party" + string(i + 1) + "xp", party[i].xp);
                scrWriteReal("party" + string(i + 1) + "hpMax", party[i].hpMax);
                scrWriteReal("party" + string(i + 1) + "hp", party[i].hp);
                scrWriteReal("party" + string(i + 1) + "spMax", party[i].spMax);
                scrWriteReal("party" + string(i + 1) + "sp", party[i].sp);
                scrWriteReal("party" + string(i + 1) + "vit", party[i].vit);
                scrWriteReal("party" + string(i + 1) + "wis", party[i].wis);
                scrWriteReal("party" + string(i + 1) + "res", party[i].res);
                scrWriteReal("party" + string(i + 1) + "atkMax", party[i].atkMax);
                scrWriteReal("party" + string(i + 1) + "atk", party[i].atk);
                scrWriteReal("party" + string(i + 1) + "defMax", party[i].defMax);
                scrWriteReal("party" + string(i + 1) + "def", party[i].def);
                scrWriteReal("party" + string(i + 1) + "spdMax", party[i].spdMax);
                scrWriteReal("party" + string(i + 1) + "spd", party[i].spd);
                scrWriteReal("party" + string(i + 1) + "evdMax", party[i].evdMax);
                scrWriteReal("party" + string(i + 1) + "evd", party[i].evd);
                
                for (j = 0; j < 11; j++)
                    scrWriteString("party" + string(i + 1) + "skill" + string(j + 1), party[i].skills[j]);
                
                scrWriteReal("party" + string(i + 1) + "growthVIT", party[i].growthVIT);
                scrWriteReal("party" + string(i + 1) + "growthWIS", party[i].growthWIS);
                scrWriteReal("party" + string(i + 1) + "growthRES", party[i].growthRES);
                scrWriteReal("party" + string(i + 1) + "growthATK", party[i].growthATK);
                scrWriteReal("party" + string(i + 1) + "growthDEF", party[i].growthDEF);
                scrWriteReal("party" + string(i + 1) + "growthSPD", party[i].growthSPD);
                scrWriteReal("party" + string(i + 1) + "growthEVD", party[i].growthEVD);
                scrWriteString("party" + string(i + 1) + "rightHand", party[i].rightHand);
                scrWriteString("party" + string(i + 1) + "leftHand", party[i].leftHand);
                scrWriteString("party" + string(i + 1) + "neck", party[i].neck);
                scrWriteString("party" + string(i + 1) + "body", party[i].body);
                scrWriteString("party" + string(i + 1) + "feet", party[i].feet);
                scrWriteReal("party" + string(i + 1) + "perkDOG", party[i].perkDOG);
                scrWriteReal("party" + string(i + 1) + "perkONEARM", party[i].perkONEARM);
                scrWriteReal("party" + string(i + 1) + "perkMELEE", party[i].perkMELEE);
                scrWriteReal("party" + string(i + 1) + "perkPISTOL", party[i].perkPISTOL);
                scrWriteReal("party" + string(i + 1) + "perkSHOTGUN", party[i].perkSHOTGUN);
                scrWriteReal("party" + string(i + 1) + "perkRIFLE", party[i].perkRIFLE);
                scrWriteReal("party" + string(i + 1) + "perkHEAVY", party[i].perkHEAVY);
                scrWriteReal("party" + string(i + 1) + "perkDOC", party[i].perkDOC);
                scrWriteReal("party" + string(i + 1) + "perkSPIRIT", party[i].perkSPIRIT);
                scrWriteReal("party" + string(i + 1) + "perkDUALW", party[i].perkDUALW);
                scrWriteReal("party" + string(i + 1) + "perkSURVIVE", party[i].perkSURVIVE);
                scrWriteReal("party" + string(i + 1) + "poisoned", party[i].poisoned);
            }
            
            scrWriteReal("latestTown", latestTown);
            scrWriteReal("battlesFought", battlesFought);
            scrWriteReal("posseDeaths", posseDeaths);
            var highestLevel = 1;
            
            for (var i = 0; i < numPlayers; i++)
            {
                if (party[i].level > highestLevel)
                    highestLevel = party[i].level;
            }
            
            scrSetRecord(false, scr12_GetTownName(latestTown));
            scrSetRecord(true, highestLevel);
            scrSetDetail(1, battlesFought);
            scrSetDetail(2, posseDeaths);
        }
        
        return true;
    }
    else
    {
        if (cheatOn)
        {
            area = AREA_PLEASANT;
            lastChurch = AREA_PLEASANT_CHURCH;
            scr12_SetupShop(area);
            numPlayers = 4;
            state = 0;
            
            with (angel)
                instance_destroy();
            
            story = 0;
            allDead = true;
            dontSave = true;
            
            for (var i = 0; i < numPlayers; i++)
            {
                obj = instance_create(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 112, o12_Player);
                obj.setup = true;
                obj.type = 8;
                obj.origType = 8;
                
                if (i == 0)
                    obj.name = scrString("name_wolf_1");
                else if (i == 1)
                    obj.name = scrString("name_wolf_2");
                else if (i == 2)
                    obj.name = scrString("name_wolf_3");
                else
                    obj.name = scrString("name_wolf_4");
                
                obj.x = 224;
                obj.y = 64;
                
                with (obj)
                {
                    hpMax = 10;
                    spMax = 8;
                    vit = 10;
                    wis = 0;
                    res = 10;
                    atkMax = 20;
                    defMax = 0;
                    spdMax = 30;
                    evdMax = 6;
                    growthVIT = 0;
                    growthRES = 2;
                    growthATK = 1;
                    growthDEF = 1;
                    growthSPD = 2;
                    growthEVD = 2;
                    hp = hpMax;
                    sp = spMax;
                    atk = atkMax;
                    def = defMax;
                    spd = spdMax;
                    evd = evdMax;
                    perkDOG = 1;
                }
                
                if (i > 0)
                {
                    obj2 = party[i - 1];
                    obj.following = obj2;
                    obj2.followedBy = obj.id;
                }
                
                party[i] = obj.id;
                obj.partyID = i;
                party[i].depth = 100 + i;
            }
            
            loadGame = true;
            state = GAMESTATE_MENU;
            substate = GAMESTATE_MENU_ITEM_USE_FEATHER_1;
            return false;
        }
        
        if (!scrReadSaveStatus())
            return false;
        
        area = scrReadReal("area", 0);
        
        if (area > 0)
        {
            lastChurch = scrReadReal("lastChurch", lastChurch);
            
            if (lastChurch == 73)
                lastChurch = 63;
            
            numPlayers = 0;
            state = 0;
            
            with (angel)
                instance_destroy();
            
            story = scrReadReal("story", 0);
            storyZad = scrReadReal("storyZad", 0);
            storyHornHead = scrReadReal("storyHornHead", 0);
            storyThunderbird = scrReadReal("storyThunderbird", 0);
            storySam = scrReadReal("storySam", 0);
            storyRobbers = scrReadReal("storyRobbers", 0);
            storyFort = scrReadReal("storyFort", 0);
            storyHorse = scrReadReal("storyHorse", 0);
            storyBetty = scrReadReal("storyBetty", 0);
            storyObelisk1 = scrReadReal("storyObelisk1", 0);
            storyObelisk2 = scrReadReal("storyObelisk2", 0);
            storyObelisk3 = scrReadReal("storyObelisk3", 0);
            storyGunsmith = scrReadReal("storyGunsmith", 0);
            storyBull = scrReadReal("storyBull", 0);
            storySmoke = scrReadReal("storySmoke", 0);
            storyDoc = scrReadReal("storyDoc", 0);
            storyLee = scrReadReal("storyLee", 0);
            storyMaria = scrReadReal("storyMaria", 0);
            storyPearl = scrReadReal("storyPearl", 0);
            storyAnne = scrReadReal("storyAnne", 0);
            storyRusty = scrReadReal("storyRusty", 0);
            storyLever1 = scrReadReal("storyLever1", 0);
            storyLever2 = scrReadReal("storyLever2", 0);
            storyLever3 = scrReadReal("storyLever3", 0);
            storyLever4 = scrReadReal("storyLever4", 0);
            storyLever5 = scrReadReal("storyLever5", 0);
            storyLever6 = scrReadReal("storyLever6", 0);
            teeth = scrReadReal("teeth", 0);
            bankBalance = scrReadReal("bankBalance", 0);
            bankYield = scrReadReal("bankYield", 0);
            
            for (var i = 0; i < invMax; i++)
                inv[i] = scrReadString("inv" + string(i), "");
            
            for (var i = 0; i < 300; i++)
                chests[i] = scrReadReal("chests" + string(i), 0);
            
            for (var i = 0; i < 11; i++)
                animals[i] = scrReadReal("animals" + string(i), 0);
            
            rideHorse = scrReadReal("rideHorse", 0);
            horseSteps = scrReadReal("horseSteps", 0);
            numPlayers = scrReadReal("numPlayers", 4);
            
            if (numPlayers > 4)
                numPlayers = 4;
            
            allDead = true;
            dontSave = true;
            
            for (var i = 0; i < numPlayers; i++)
            {
                obj = instance_create(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 112, o12_Player);
                obj.setup = true;
                obj.type = scrReadReal("party" + string(i + 1) + "type", i + 1);
                obj.origType = scrReadReal("party" + string(i + 1) + "origType", i + 1);
                obj.name = scrReadString("party" + string(i + 1) + "name", "NAME");
                obj.x = scrReadReal("party" + string(i + 1) + "x", 224);
                obj.y = scrReadReal("party" + string(i + 1) + "y", 64);
                obj.level = scrReadReal("party" + string(i + 1) + "level", 1);
                obj.xp = scrReadReal("party" + string(i + 1) + "xp", 1);
                obj.hpMax = scrReadReal("party" + string(i + 1) + "hpMax", 1);
                obj.hp = scrReadReal("party" + string(i + 1) + "hp", 1);
                
                if (obj.hp > 0)
                    allDead = false;
                
                obj.spMax = scrReadReal("party" + string(i + 1) + "spMax", 1);
                obj.sp = scrReadReal("party" + string(i + 1) + "sp", 1);
                obj.vit = scrReadReal("party" + string(i + 1) + "vit", 1);
                obj.wis = scrReadReal("party" + string(i + 1) + "wis", 1);
                obj.res = scrReadReal("party" + string(i + 1) + "res", 1);
                obj.atkMax = scrReadReal("party" + string(i + 1) + "atkMax", 1);
                obj.atk = obj.atkMax;
                obj.defMax = scrReadReal("party" + string(i + 1) + "defMax", 1);
                obj.def = obj.defMax;
                obj.spdMax = scrReadReal("party" + string(i + 1) + "spdMax", 1);
                obj.spd = obj.spdMax;
                obj.evdMax = scrReadReal("party" + string(i + 1) + "evdMax", 1);
                obj.evd = obj.evdMax;
                
                for (j = 0; j < 11; j++)
                    obj.skills[j] = scrReadString("party" + string(i + 1) + "skill" + string(j + 1), "");
                
                obj.growthVIT = scrReadReal("party" + string(i + 1) + "growthVIT", 1);
                obj.growthWIS = scrReadReal("party" + string(i + 1) + "growthWIS", 1);
                obj.growthRES = scrReadReal("party" + string(i + 1) + "growthRES", 1);
                obj.growthATK = scrReadReal("party" + string(i + 1) + "growthATK", 1);
                obj.growthDEF = scrReadReal("party" + string(i + 1) + "growthDEF", 1);
                obj.growthSPD = scrReadReal("party" + string(i + 1) + "growthSPD", 1);
                obj.growthEVD = scrReadReal("party" + string(i + 1) + "growthEVD", 1);
                obj.rightHand = scrReadString("party" + string(i + 1) + "rightHand", "");
                obj.leftHand = scrReadString("party" + string(i + 1) + "leftHand", "");
                obj.neck = scrReadString("party" + string(i + 1) + "neck", "");
                obj.body = scrReadString("party" + string(i + 1) + "body", "");
                obj.feet = scrReadString("party" + string(i + 1) + "feet", "");
                obj.perkDOG = scrReadReal("party" + string(i + 1) + "perkDOG", 0);
                obj.perkONEARM = scrReadReal("party" + string(i + 1) + "perkONEARM", 0);
                obj.perkMELEE = scrReadReal("party" + string(i + 1) + "perkMELEE", 0);
                obj.perkPISTOL = scrReadReal("party" + string(i + 1) + "perkPISTOL", 0);
                obj.perkSHOTGUN = scrReadReal("party" + string(i + 1) + "perkSHOTGUN", 0);
                obj.perkRIFLE = scrReadReal("party" + string(i + 1) + "perkRIFLE", 0);
                obj.perkHEAVY = scrReadReal("party" + string(i + 1) + "perkHEAVY", 0);
                obj.perkDOC = scrReadReal("party" + string(i + 1) + "perkDOC", 0);
                obj.perkSPIRIT = scrReadReal("party" + string(i + 1) + "perkSPIRIT", 0);
                obj.perkDUALW = scrReadReal("party" + string(i + 1) + "perkDUALW", 0);
                obj.perkSURVIVE = scrReadReal("party" + string(i + 1) + "perkSURVIVE", 0);
                obj.poisoned = scrReadReal("party" + string(i + 1) + "poisoned", 0);
                
                if (i > 0)
                {
                    obj2 = party[i - 1];
                    obj.following = obj2;
                    obj2.followedBy = obj.id;
                }
                
                party[i] = obj.id;
                obj.partyID = i;
                party[i].depth = 100 + i;
            }
            
            scr12_SetupShop(area);
            latestTown = scrReadReal("latestTown", 1);
            battlesFought = scrReadReal("battlesFought", 0);
            posseDeaths = scrReadReal("posseDeaths", 0);
            loadGame = true;
            
            if (allDead)
            {
                state = GAMESTATE_MAP;
                substate = -99;
            }
            else
            {
                state = GAMESTATE_MENU;
                substate = GAMESTATE_MENU_ITEM_USE_FEATHER_1;
            }
        }
    }
    
    return false;
}
