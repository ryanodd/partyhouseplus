function scr37_SaveGame(arg0)
{
    if (arg0 == 99 || arg0 == 0)
    {
        with (o37_Game)
        {
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, -1);
            scrSetGoal(global.GARDEN_WIN, -1);
            scrReadWrite(0, "currRun", currRun, 0, true);
            scrReadWrite(0, "prest1", prest1, 0, true);
            scrReadWrite(0, "prest2", prest2, 0, true);
            scrReadWrite(0, "prest3", prest3, 0, true);
            scrReadWrite(0, "canPrestUp", canPrestUp, 0, true);
            scrReadWrite(0, "gold", gold, 0, true);
            scrReadWrite(0, "dunLoc0", dunLoc[0], 0, true);
            scrReadWrite(0, "dunLoc1", dunLoc[1], 0, true);
            scrReadWrite(0, "dunLoc2", dunLoc[2], 0, true);
            scrReadWrite(0, "dunLoc3", dunLoc[3], 0, true);
            scrReadWrite(0, "dunLoc4", dunLoc[4], 0, true);
            scrReadWrite(0, "dunLoc5", dunLoc[5], 0, true);
            scrReadWrite(0, "dunLoc6", dunLoc[6], 0, true);
            scrReadWrite(0, "dunShop0", shop[0], 0, true);
            scrReadWrite(0, "dunShop1", shop[1], 1, true);
            scrReadWrite(0, "dunShop2", shop[2], 2, true);
            scrReadWrite(0, "dunShop3", shop[3], 3, true);
            scrReadWrite(0, "dunShop4", shop[4], 4, true);
            scrReadWrite(0, "dunShop5", shop[5], 5, true);
            scrReadWrite(0, "dunShop6", shop[6], 6, true);
            scrReadWrite(0, "keyItem0", keyItem[0], 0, true);
            scrReadWrite(0, "keyItem1", keyItem[1], 0, true);
            scrReadWrite(0, "keyItem2", keyItem[2], 0, true);
            scrReadWrite(0, "keyItem3", keyItem[3], 0, true);
            scrReadWrite(0, "keyItem4", keyItem[4], 0, true);
            scrReadWrite(0, "keyItem5", keyItem[5], 0, true);
            scrReadWrite(0, "keyItem6", keyItem[6], 0, true);
            scrReadWrite(0, "keyItem7", keyItem[7], 0, true);
            scrReadWrite(0, "keyItem8", keyItem[8], 0, true);
            scrReadWrite(0, "obsA", obsA, 1, true);
            scrReadWrite(0, "obsB", obsB, 0, true);
            scrReadWrite(0, "obsC", obsC, 1, true);
            scrReadWrite(0, "teleporter0", teleporter[0], 0, true);
            scrReadWrite(0, "teleporter1", teleporter[1], 0, true);
            scrReadWrite(0, "teleporter2", teleporter[2], 0, true);
            scrReadWrite(0, "teleporter3", teleporter[3], 0, true);
            scrReadWrite(0, "drops", drops, 0, true);
            scrReadWrite(0, "ingots", ingots, 0, true);
            scrReadWrite(0, "meat", meat, 0, true);
            scrReadWrite(0, "science", science, 0, true);
            scrReadWrite(0, "silk", silk, 0, true);
            scrReadWrite(0, "tokens", tokens, 0, true);
            scrReadWrite(0, "gear", gear, 0, true);
            scrReadWrite(0, "shipPart1", shipPart1, 0, true);
            scrReadWrite(0, "shipPart2", shipPart2, 0, true);
            scrReadWrite(0, "shipPart3", shipPart3, 0, true);
            scrReadWrite(0, "gun", gun, 0, true);
            scrReadWrite(0, "ufo", ufo, 0, true);
            scrReadWrite(0, "letter", tLetter, 0, true);
            scrReadWrite(0, "spider", spider, 0, true);
            scrReadWrite(0, "friends", friends, 0, true);
            scrReadWrite(0, "labrats", labrats, 0, true);
            scrReadWrite(0, "plants", plants, 0, true);
            scrReadWrite(0, "shop0", shopBought[0], 0, true);
            scrReadWrite(0, "shop1", shopBought[1], 0, true);
            scrReadWrite(0, "shop2", shopBought[2], 0, true);
            scrReadWrite(0, "shop3", shopBought[3], 0, true);
            scrReadWrite(0, "shop4", shopBought[4], 0, true);
            scrReadWrite(0, "shop5", shopBought[5], 0, true);
            scrReadWrite(0, "shack", shack, 0, true);
            scrReadWrite(0, "shackMeat", shackMeat, 0, true);
            scrReadWrite(0, "meatAlarm", meatAlarm, 0, true);
            scrReadWrite(0, "house1", house1, 0, true);
            scrReadWrite(0, "house2", house2, 0, true);
            scrReadWrite(0, "silo1", silo1, 0, true);
            scrReadWrite(0, "silo2", silo2, 0, true);
            scrReadWrite(0, "bench0", benches[0], 0, true);
            scrReadWrite(0, "bench1", benches[1], 0, true);
            scrReadWrite(0, "bench2", benches[2], 0, true);
            scrReadWrite(0, "bench3", benches[3], 0, true);
            scrReadWrite(0, "bench4", benches[4], 0, true);
            scrReadWrite(0, "bench5", benches[5], 0, true);
            var _numParts = shipPart1 + shipPart2 + shipPart3;
            scrSetRecord(false, _numParts);
            scrSetRecord(true, _numParts);
            scrSetDetail(1, drops);
            scrSetDetail(2, ingots);
            scrSetDetail(3, meat);
            scrSetDetail(4, science);
            scrSetDetail(5, silk);
            scrSetDetail(6, tokens);
        }
        
        return true;
    }
    else if (arg0 == 1)
    {
        with (o37_Game)
        {
            if (!scrReadNewGameStatus())
                exit;
            
            state = 0;
            substate = 0;
            cutCount = 60;
            instance_create(640, 160, o37_Player);
            
            with (o37_UFOFly)
                visible = false;
            
            currRun = scrReadWrite(0, "currRun", currRun, 0, false);
            prest1 = scrReadWrite(0, "prest1", prest1, 0, false);
            prest2 = scrReadWrite(0, "prest2", prest2, 0, false);
            prest3 = scrReadWrite(0, "prest3", prest3, 0, false);
            canPrestUp = scrReadWrite(0, "canPrestUp", canPrestUp, 0, false);
            gold = scrReadWrite(0, "gold", gold, 0, false);
            dunLoc[0] = scrReadWrite(0, "dunLoc0", dunLoc[0], 0, false);
            dunLoc[1] = scrReadWrite(0, "dunLoc1", dunLoc[1], 0, false);
            dunLoc[2] = scrReadWrite(0, "dunLoc2", dunLoc[2], 0, false);
            dunLoc[3] = scrReadWrite(0, "dunLoc3", dunLoc[3], 0, false);
            dunLoc[4] = scrReadWrite(0, "dunLoc4", dunLoc[4], 0, false);
            dunLoc[5] = scrReadWrite(0, "dunLoc5", dunLoc[5], 0, false);
            dunLoc[6] = scrReadWrite(0, "dunLoc6", dunLoc[6], 0, false);
            shop[0] = scrReadWrite(0, "dunShop0", shop[0], 0, false);
            shop[1] = scrReadWrite(0, "dunShop1", shop[1], 1, false);
            shop[2] = scrReadWrite(0, "dunShop2", shop[2], 2, false);
            shop[3] = scrReadWrite(0, "dunShop3", shop[3], 3, false);
            shop[4] = scrReadWrite(0, "dunShop4", shop[4], 4, false);
            shop[5] = scrReadWrite(0, "dunShop5", shop[5], 5, false);
            shop[6] = scrReadWrite(0, "dunShop6", shop[6], 6, false);
            keyItem[0] = scrReadWrite(0, "keyItem0", keyItem[0], 0, false);
            keyItem[1] = scrReadWrite(0, "keyItem1", keyItem[1], 0, false);
            keyItem[2] = scrReadWrite(0, "keyItem2", keyItem[2], 0, false);
            keyItem[3] = scrReadWrite(0, "keyItem3", keyItem[3], 0, false);
            keyItem[4] = scrReadWrite(0, "keyItem4", keyItem[4], 0, false);
            keyItem[5] = scrReadWrite(0, "keyItem5", keyItem[5], 0, false);
            keyItem[6] = scrReadWrite(0, "keyItem6", keyItem[6], 0, false);
            keyItem[7] = scrReadWrite(0, "keyItem7", keyItem[7], 0, false);
            keyItem[8] = scrReadWrite(0, "keyItem8", keyItem[8], 0, false);
            obsA = scrReadWrite(0, "obsA", obsA, 1, false);
            obsB = scrReadWrite(0, "obsB", obsB, 0, false);
            obsC = scrReadWrite(0, "obsC", obsC, 1, false);
            teleporter[0] = scrReadWrite(0, "teleporter0", teleporter[0], 0, false);
            teleporter[1] = scrReadWrite(0, "teleporter1", teleporter[1], 0, false);
            teleporter[2] = scrReadWrite(0, "teleporter2", teleporter[2], 0, false);
            teleporter[3] = scrReadWrite(0, "teleporter3", teleporter[3], 0, false);
            drops = scrReadWrite(0, "drops", drops, 0, false);
            ingots = scrReadWrite(0, "ingots", ingots, 0, false);
            meat = scrReadWrite(0, "meat", meat, 0, false);
            science = scrReadWrite(0, "science", science, 0, false);
            silk = scrReadWrite(0, "silk", silk, 0, false);
            tokens = scrReadWrite(0, "tokens", tokens, 0, false);
            gear = scrReadWrite(0, "gear", gear, 0, false);
            shipPart1 = scrReadWrite(0, "shipPart1", shipPart1, 0, false);
            shipPart2 = scrReadWrite(0, "shipPart2", shipPart2, 0, false);
            shipPart3 = scrReadWrite(0, "shipPart3", shipPart3, 0, false);
            gun = scrReadWrite(0, "gun", gun, 0, false);
            ufo = scrReadWrite(0, "ufo", ufo, 0, false);
            tLetter = scrReadWrite(0, "letter", tLetter, 0, false);
            spider = scrReadWrite(0, "spider", spider, 0, false);
            friends = scrReadWrite(0, "friends", friends, 0, false);
            labrats = scrReadWrite(0, "labrats", labrats, 0, false);
            plants = scrReadWrite(0, "plants", plants, 0, false);
            shopBought[0] = scrReadWrite(0, "shop0", shopBought[0], 0, false);
            shopBought[1] = scrReadWrite(0, "shop1", shopBought[1], 0, false);
            shopBought[2] = scrReadWrite(0, "shop2", shopBought[2], 0, false);
            shopBought[3] = scrReadWrite(0, "shop3", shopBought[3], 0, false);
            shopBought[4] = scrReadWrite(0, "shop4", shopBought[4], 0, false);
            shopBought[5] = scrReadWrite(0, "shop5", shopBought[5], 0, false);
            shack = scrReadWrite(0, "shack", shack, 0, false);
            shackMeat = scrReadWrite(0, "shackMeat", shackMeat, 0, false);
            meatAlarm = scrReadWrite(0, "meatAlarm", meatAlarm, 0, false);
            house1 = scrReadWrite(0, "house1", house1, 0, false);
            house2 = scrReadWrite(0, "house2", house2, 0, false);
            silo1 = scrReadWrite(0, "silo1", silo1, 0, false);
            silo2 = scrReadWrite(0, "silo2", silo2, 0, false);
            benches[0] = scrReadWrite(0, "bench0", benches[0], 0, false);
            benches[1] = scrReadWrite(0, "bench1", benches[1], 0, false);
            benches[2] = scrReadWrite(0, "bench2", benches[2], 0, false);
            benches[3] = scrReadWrite(0, "bench3", benches[3], 0, false);
            benches[4] = scrReadWrite(0, "bench4", benches[4], 0, false);
            benches[5] = scrReadWrite(0, "bench5", benches[5], 0, false);
        }
    }
    
    return false;
}
