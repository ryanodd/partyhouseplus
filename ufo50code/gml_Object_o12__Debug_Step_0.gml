scrGetInput(0);
var selRowMax1 = 24;
var selRowMax2 = 24;

if (pressUp)
{
    if (selCol == 0)
    {
        selRow -= 1;
        
        if (selRow < 0)
            selRow = selRowMax1;
    }
    else
    {
        selRow -= 1;
        
        if (selRow < 0)
            selRow = selRowMax2;
    }
}
else if (pressDown)
{
    if (selCol == 0)
    {
        selRow += 1;
        
        if (selRow > selRowMax1)
            selRow = 0;
    }
    else
    {
        selRow += 1;
        
        if (selRow > selRowMax2)
            selRow = 0;
    }
}
else if (pressLeft)
{
    if (selCol == 0)
        selCol = 1;
    else
        selCol = 0;
}
else if (pressRight)
{
    if (selCol == 0)
        selCol = 1;
    else
        selCol = 0;
}

if (fire2pressed)
{
    with (o12__Game)
        scrSfx(soundNameEntryNext, 50);
    
    if (selCol == 0)
    {
        if (selRow == 0)
        {
            if (room != rm12_Cowboys)
            {
                with (o12__Game)
                {
                    scr12_WarpSetDest(true, rm12_Cowboys, area, AREA_PLEASANT, 0, 0, 512, 288, 224, 256, false, false);
                    state = GAMESTATE_WARP_FINISH;
                }
            }
            else
            {
                with (o12__Game)
                {
                    if (area == AREA_AGARTHA)
                        scr12_WarpSetDest(false, rm12_Cowboys, area, AREA_PLEASANT, 0, 0, 512, 288, 224, 256, false, false);
                    else if (area == AREA_PLEASANT)
                        scr12_WarpSetDest(false, rm12_Cowboys, area, AREA_SANTONIO, 528, 0, 512, 576, 752, 544, false, false);
                    else if (area == AREA_SANTONIO)
                        scr12_WarpSetDest(false, rm12_Cowboys, area, AREA_HESTON, 0, 304, 512, 352, 256, 624, false, false);
                    else if (area == AREA_HESTON)
                        scr12_WarpSetDest(false, rm12_Cowboys, area, AREA_AUSTER, 0, 672, 512, 352, 96, 992, false, false);
                    else if (area == AREA_AUSTER)
                        scr12_WarpSetDest(false, rm12_Cowboys, area, AREA_FORTJASON, 0, 1040, 512, 576, 256, 1584, false, false);
                    else if (area == AREA_FORTJASON)
                        scr12_WarpSetDest(false, rm12_Cowboys, area, AREA_RIOVALLE, 1728, 896, 512, 352, 1984, 1216, false, false);
                    else if (area == AREA_RIOVALLE)
                        scr12_WarpSetDest(false, rm12_Cowboys, area, AREA_ELPASAJE, 1728, 1264, 512, 352, 1984, 1584, false, false);
                    else if (area == AREA_ELPASAJE)
                        scr12_WarpSetDest(false, rm12_Cowboys, area, AREA_LAWBUCK, 1056, 0, 512, 576, 1376, 544, false, false);
                    else if (area == AREA_LAWBUCK)
                        scr12_WarpSetDest(false, rm12_Cowboys, area, AREA_AGARTHA, 2256, 896, 512, 352, 2496, 1216, false, false);
                    else
                        scr12_WarpSetDest(false, rm12_Cowboys, area, AREA_PLEASANT, 0, 0, 512, 288, 224, 256, false, false);
                    
                    state = GAMESTATE_WARP_FINISH;
                }
            }
        }
        
        if (selRow == 1)
        {
            with (o12__Game)
            {
                for (var _tempPartyNum = 0; _tempPartyNum < numPlayers; _tempPartyNum++)
                {
                    if (party[_tempPartyNum].level < 50)
                    {
                        scr12_BattlePartyLevelUp(_tempPartyNum, false);
                        scr12_PartyLevelUpPerks(_tempPartyNum, false);
                    }
                }
            }
        }
        
        if (selRow == 2)
            scr12_TeethGet(1000, true);
        
        if (selRow == 3)
            scr12_InvAdd("TOOLBOX");
        
        if (selRow == 4)
            scr12_InvAdd("LETTER");
        
        if (selRow == 5)
            scr12_InvAdd("M. MIRROR");
        
        if (selRow == 6)
            scr12_InvAdd("RUSTY KEY");
        
        if (selRow == 7)
            scr12_InvAdd("DETONATOR");
        
        if (selRow == 8)
            scr12_InvAdd("DEVIL HORN");
        
        if (selRow == 9)
            scr12_InvAdd("HORSESHOE");
        
        if (selRow == 10)
            scr12_InvAdd("HAMMER");
        
        if (selRow == 11)
            scr12_InvAdd("SCALE");
        
        if (selRow == 12)
        {
            with (o12__Game)
            {
                for (var _tempPartyNum = 0; _tempPartyNum < numPlayers; _tempPartyNum++)
                {
                    if (party[_tempPartyNum].type == 2)
                    {
                        for (var _i = 0; _i < 10; _i++)
                            party[_tempPartyNum].skills[_i] = "";
                        
                        scr12_SkillAdd("HEAL", _tempPartyNum);
                        scr12_SkillAdd("HOWL", _tempPartyNum);
                        scr12_SkillAdd("SHIELD", _tempPartyNum);
                        scr12_SkillAdd("HEAL2", _tempPartyNum);
                        scr12_SkillAdd("REVIVE", _tempPartyNum);
                        scr12_SkillAdd("GALLOP", _tempPartyNum);
                        scr12_SkillAdd("FLAP", _tempPartyNum);
                        scr12_SkillAdd("HAWKEYE", _tempPartyNum);
                        scr12_SkillAdd("ANTI", _tempPartyNum);
                        scr12_SkillAdd("REGEN", _tempPartyNum);
                    }
                }
            }
        }
        
        if (selRow == 13)
        {
            with (o12__Game)
            {
                for (var _tempPartyNum = 0; _tempPartyNum < numPlayers; _tempPartyNum++)
                {
                    if (party[_tempPartyNum].type == 2)
                    {
                        for (var _i = 0; _i < 10; _i++)
                            party[_tempPartyNum].skills[_i] = "";
                        
                        scr12_SkillAdd("FORAGE", _tempPartyNum);
                        scr12_SkillAdd("FANG", _tempPartyNum);
                        scr12_SkillAdd("SNAP", _tempPartyNum);
                        scr12_SkillAdd("CRUSH", _tempPartyNum);
                        scr12_SkillAdd("FLURRY", _tempPartyNum);
                        scr12_SkillAdd("KICK", _tempPartyNum);
                        scr12_SkillAdd("LEECH", _tempPartyNum);
                        scr12_SkillAdd("GUST", _tempPartyNum);
                        scr12_SkillAdd("SQUEEZE", _tempPartyNum);
                        scr12_SkillAdd("CAMO", _tempPartyNum);
                    }
                }
            }
        }
        
        if (selRow == 14)
        {
            with (o12__Game)
            {
                for (var _tempPartyNum = 0; _tempPartyNum < numPlayers; _tempPartyNum++)
                {
                    if (party[_tempPartyNum].type == 4)
                    {
                        for (var _i = 0; _i < 10; _i++)
                            party[_tempPartyNum].skills[_i] = "";
                        
                        scr12_SkillAdd("MINE", _tempPartyNum);
                        scr12_SkillAdd("PILFER", _tempPartyNum);
                        scr12_SkillAdd("STRIKE", _tempPartyNum);
                        scr12_SkillAdd("MULTHIT", _tempPartyNum);
                        scr12_SkillAdd("BERSERK", _tempPartyNum);
                        scr12_SkillAdd("HARDEN", _tempPartyNum);
                        scr12_SkillAdd("LEECH", _tempPartyNum);
                        scr12_SkillAdd("CONCEAL", _tempPartyNum);
                        scr12_SkillAdd("BREAK", _tempPartyNum);
                        scr12_SkillAdd("EXECUTE", _tempPartyNum);
                    }
                }
            }
        }
        
        if (selRow == 15)
        {
            with (o12__Game)
            {
                story++;
                
                if (story > 25)
                    story = 0;
            }
        }
        
        if (selRow == 16)
        {
            with (o12__Game)
            {
                for (var _tempPartyNum = 0; _tempPartyNum < numPlayers; _tempPartyNum++)
                {
                    if (party[_tempPartyNum].perkMELEE > 0)
                        party[_tempPartyNum].perkMELEE++;
                    
                    if (party[_tempPartyNum].perkPISTOL > 0)
                        party[_tempPartyNum].perkPISTOL++;
                    
                    if (party[_tempPartyNum].perkSHOTGUN > 0)
                        party[_tempPartyNum].perkSHOTGUN++;
                    
                    if (party[_tempPartyNum].perkHEAVY > 0)
                        party[_tempPartyNum].perkHEAVY++;
                    
                    if (party[_tempPartyNum].perkDOC > 0)
                        party[_tempPartyNum].perkDOC++;
                    
                    if (party[_tempPartyNum].perkSPIRIT > 0)
                        party[_tempPartyNum].perkSPIRIT++;
                    
                    if (party[_tempPartyNum].perkSURVIVE > 0)
                        party[_tempPartyNum].perkSURVIVE++;
                }
            }
        }
        
        if (selRow == 17)
        {
            with (o12__Game)
            {
                storyHornHead = 2;
                storyRobbers = 1;
                
                if (story < 15)
                    story = 15;
            }
        }
        
        if (selRow == 18)
        {
            with (o12__Game)
            {
                returnHorse = false;
                rideHorse = HORSE_RENTED;
                horseSteps = 0;
            }
        }
        
        if (selRow == 19)
        {
            with (o12__Game)
            {
                var _changeRoom = false;
                
                if (room != rm12_Cowboys)
                    _changeRoom = true;
                
                story = 2;
                
                with (o12__Game)
                {
                    for (var _tempPartyNum = 0; _tempPartyNum < numPlayers; _tempPartyNum++)
                    {
                        if (party[_tempPartyNum].type == 2)
                        {
                            for (var _i = 0; _i < 10; _i++)
                                party[_tempPartyNum].skills[_i] = "";
                            
                            scr12_SkillAdd("FORAGE", _tempPartyNum);
                            scr12_SkillAdd("FANG", _tempPartyNum);
                        }
                        
                        if (party[_tempPartyNum].type == 4)
                        {
                            for (var _i = 0; _i < 10; _i++)
                                party[_tempPartyNum].skills[_i] = "";
                            
                            scr12_SkillAdd("MINE", _tempPartyNum);
                            scr12_SkillAdd("PILFER", _tempPartyNum);
                        }
                    }
                }
                
                for (var _tempNumLevels = 0; _tempNumLevels < 5; _tempNumLevels++)
                {
                    for (var _tempPartyNum = 0; _tempPartyNum < numPlayers; _tempPartyNum++)
                    {
                        if (party[_tempPartyNum].level < 5)
                        {
                            scr12_BattlePartyLevelUp(_tempPartyNum, false);
                            scr12_PartyLevelUpPerks(_tempPartyNum, false);
                        }
                    }
                }
                
                scr12_WarpSetDest(_changeRoom, rm12_Cowboys, area, AREA_SANTONIO, 528, 0, 512, 576, 752, 544, false, false);
            }
            
            instance_destroy();
            exit;
        }
        
        if (selRow == 20)
        {
            with (o12__Game)
            {
                var _changeRoom = false;
                
                if (room != rm12_Cowboys)
                    _changeRoom = true;
                
                story = 3;
                
                with (o12__Game)
                {
                    storyHornHead = 2;
                    
                    for (var _tempPartyNum = 0; _tempPartyNum < numPlayers; _tempPartyNum++)
                    {
                        if (party[_tempPartyNum].type == 2)
                        {
                            for (var _i = 0; _i < 10; _i++)
                                party[_tempPartyNum].skills[_i] = "";
                            
                            scr12_SkillAdd("FORAGE", _tempPartyNum);
                            scr12_SkillAdd("FANG", _tempPartyNum);
                            scr12_SkillAdd("LEECH", _tempPartyNum);
                            scr12_SkillAdd("GUST", _tempPartyNum);
                        }
                        
                        if (party[_tempPartyNum].type == 4)
                        {
                            for (var _i = 0; _i < 10; _i++)
                                party[_tempPartyNum].skills[_i] = "";
                            
                            scr12_SkillAdd("MINE", _tempPartyNum);
                            scr12_SkillAdd("PILFER", _tempPartyNum);
                            scr12_SkillAdd("STRIKE", _tempPartyNum);
                            scr12_SkillAdd("MULTHIT", _tempPartyNum);
                            scr12_SkillAdd("LEECH", _tempPartyNum);
                        }
                    }
                }
                
                for (var _tempNumLevels = 0; _tempNumLevels < 10; _tempNumLevels++)
                {
                    for (var _tempPartyNum = 0; _tempPartyNum < numPlayers; _tempPartyNum++)
                    {
                        if (party[_tempPartyNum].level < 10)
                        {
                            scr12_BattlePartyLevelUp(_tempPartyNum, false);
                            scr12_PartyLevelUpPerks(_tempPartyNum, false);
                        }
                    }
                }
                
                scr12_WarpSetDest(_changeRoom, rm12_Cowboys, area, AREA_FORTJASON, 0, 1040, 512, 576, 256, 1584, false, false);
            }
            
            instance_destroy();
            exit;
        }
        
        if (selRow == 21)
        {
            with (o12__Game)
            {
                var _changeRoom = false;
                
                if (room != rm12_Cowboys)
                    _changeRoom = true;
                
                story = 12;
                
                with (o12__Game)
                {
                    storyHornHead = 2;
                    storyRobbers = 1;
                    
                    for (var _tempPartyNum = 0; _tempPartyNum < numPlayers; _tempPartyNum++)
                    {
                        if (party[_tempPartyNum].type == 2)
                        {
                            for (var _i = 0; _i < 10; _i++)
                                party[_tempPartyNum].skills[_i] = "";
                            
                            scr12_SkillAdd("FORAGE", _tempPartyNum);
                            scr12_SkillAdd("FANG", _tempPartyNum);
                            scr12_SkillAdd("SNAP", _tempPartyNum);
                            scr12_SkillAdd("FLURRY", _tempPartyNum);
                            scr12_SkillAdd("KICK", _tempPartyNum);
                            scr12_SkillAdd("LEECH", _tempPartyNum);
                            scr12_SkillAdd("GUST", _tempPartyNum);
                            scr12_SkillAdd("SQUEEZE", _tempPartyNum);
                            scr12_SkillAdd("CAMO", _tempPartyNum);
                        }
                        
                        if (party[_tempPartyNum].type == 4)
                        {
                            for (var _i = 0; _i < 10; _i++)
                                party[_tempPartyNum].skills[_i] = "";
                            
                            scr12_SkillAdd("MINE", _tempPartyNum);
                            scr12_SkillAdd("PILFER", _tempPartyNum);
                            scr12_SkillAdd("STRIKE", _tempPartyNum);
                            scr12_SkillAdd("MULTHIT", _tempPartyNum);
                            scr12_SkillAdd("BERSERK", _tempPartyNum);
                            scr12_SkillAdd("HARDEN", _tempPartyNum);
                            scr12_SkillAdd("LEECH", _tempPartyNum);
                            scr12_SkillAdd("CONCEAL", _tempPartyNum);
                            scr12_SkillAdd("BREAK", _tempPartyNum);
                        }
                    }
                }
                
                scr12_InvAdd("DETONATOR");
                
                for (var _tempNumLevels = 0; _tempNumLevels < 20; _tempNumLevels++)
                {
                    for (var _tempPartyNum = 0; _tempPartyNum < numPlayers; _tempPartyNum++)
                    {
                        if (party[_tempPartyNum].level < 20)
                        {
                            scr12_BattlePartyLevelUp(_tempPartyNum, false);
                            scr12_PartyLevelUpPerks(_tempPartyNum, false);
                        }
                    }
                }
                
                scr12_WarpSetDest(_changeRoom, rm12_Cowboys, area, AREA_FORTJASON, 0, 1040, 512, 576, 256, 1584, false, false);
            }
            
            instance_destroy();
            exit;
        }
        
        if (selRow == 22)
        {
            with (o12__Game)
            {
                var _changeRoom = false;
                
                if (room != rm12_Cowboys)
                    _changeRoom = true;
                
                story = 15;
                
                with (o12__Game)
                {
                    storyHornHead = 2;
                    storyRobbers = 1;
                    
                    for (var _tempPartyNum = 0; _tempPartyNum < numPlayers; _tempPartyNum++)
                    {
                        if (party[_tempPartyNum].type == 2)
                        {
                            for (var _i = 0; _i < 10; _i++)
                                party[_tempPartyNum].skills[_i] = "";
                            
                            scr12_SkillAdd("FORAGE", _tempPartyNum);
                            scr12_SkillAdd("FANG", _tempPartyNum);
                            scr12_SkillAdd("SNAP", _tempPartyNum);
                            scr12_SkillAdd("FLURRY", _tempPartyNum);
                            scr12_SkillAdd("KICK", _tempPartyNum);
                            scr12_SkillAdd("LEECH", _tempPartyNum);
                            scr12_SkillAdd("GUST", _tempPartyNum);
                            scr12_SkillAdd("SQUEEZE", _tempPartyNum);
                            scr12_SkillAdd("CAMO", _tempPartyNum);
                        }
                        
                        if (party[_tempPartyNum].type == 4)
                        {
                            for (var _i = 0; _i < 10; _i++)
                                party[_tempPartyNum].skills[_i] = "";
                            
                            scr12_SkillAdd("MINE", _tempPartyNum);
                            scr12_SkillAdd("PILFER", _tempPartyNum);
                            scr12_SkillAdd("STRIKE", _tempPartyNum);
                            scr12_SkillAdd("MULTHIT", _tempPartyNum);
                            scr12_SkillAdd("BERSERK", _tempPartyNum);
                            scr12_SkillAdd("HARDEN", _tempPartyNum);
                            scr12_SkillAdd("LEECH", _tempPartyNum);
                            scr12_SkillAdd("CONCEAL", _tempPartyNum);
                        }
                    }
                }
                
                for (var _tempNumLevels = 0; _tempNumLevels < 25; _tempNumLevels++)
                {
                    for (var _tempPartyNum = 0; _tempPartyNum < numPlayers; _tempPartyNum++)
                    {
                        if (party[_tempPartyNum].level < 25)
                        {
                            scr12_BattlePartyLevelUp(_tempPartyNum, false);
                            scr12_PartyLevelUpPerks(_tempPartyNum, false);
                        }
                    }
                }
                
                scr12_WarpSetDest(_changeRoom, rm12_Cowboys, area, AREA_LAWBUCK, 1056, 0, 512, 576, 1376, 544, false, false);
            }
            
            instance_destroy();
            exit;
        }
        
        if (selRow == 23)
        {
            with (o12__Game)
            {
                var _changeRoom = false;
                
                if (room != rm12_Cowboys)
                    _changeRoom = true;
                
                story = 22;
                
                with (o12__Game)
                {
                    storyHornHead = 2;
                    storyRobbers = 1;
                    
                    for (var _tempPartyNum = 0; _tempPartyNum < numPlayers; _tempPartyNum++)
                    {
                        if (party[_tempPartyNum].type == 2)
                        {
                            for (var _i = 0; _i < 10; _i++)
                                party[_tempPartyNum].skills[_i] = "";
                            
                            scr12_SkillAdd("FORAGE", _tempPartyNum);
                            scr12_SkillAdd("FANG", _tempPartyNum);
                            scr12_SkillAdd("SNAP", _tempPartyNum);
                            scr12_SkillAdd("CRUSH", _tempPartyNum);
                            scr12_SkillAdd("FLURRY", _tempPartyNum);
                            scr12_SkillAdd("KICK", _tempPartyNum);
                            scr12_SkillAdd("LEECH", _tempPartyNum);
                            scr12_SkillAdd("GUST", _tempPartyNum);
                            scr12_SkillAdd("SQUEEZE", _tempPartyNum);
                            scr12_SkillAdd("CAMO", _tempPartyNum);
                        }
                        
                        if (party[_tempPartyNum].type == 4)
                        {
                            for (var _i = 0; _i < 10; _i++)
                                party[_tempPartyNum].skills[_i] = "";
                            
                            scr12_SkillAdd("MINE", _tempPartyNum);
                            scr12_SkillAdd("PILFER", _tempPartyNum);
                            scr12_SkillAdd("STRIKE", _tempPartyNum);
                            scr12_SkillAdd("MULTHIT", _tempPartyNum);
                            scr12_SkillAdd("BERSERK", _tempPartyNum);
                            scr12_SkillAdd("HARDEN", _tempPartyNum);
                            scr12_SkillAdd("LEECH", _tempPartyNum);
                            scr12_SkillAdd("CONCEAL", _tempPartyNum);
                            scr12_SkillAdd("BREAK", _tempPartyNum);
                            scr12_SkillAdd("EXECUTE", _tempPartyNum);
                        }
                    }
                }
                
                for (var _tempNumLevels = 0; _tempNumLevels < 30; _tempNumLevels++)
                {
                    for (var _tempPartyNum = 0; _tempPartyNum < numPlayers; _tempPartyNum++)
                    {
                        if (party[_tempPartyNum].level < 30)
                        {
                            scr12_BattlePartyLevelUp(_tempPartyNum, false);
                            scr12_PartyLevelUpPerks(_tempPartyNum, false);
                        }
                    }
                }
                
                scr12_WarpSetDest(_changeRoom, rm12_Cowboys, area, AREA_LAWBUCK, 1056, 0, 512, 576, 1376, 544, false, false);
            }
            
            instance_destroy();
            exit;
        }
        
        if (selRow == 24)
        {
            with (o12__Game)
            {
                var _changeRoom = false;
                
                if (room != rm12_Cowboys)
                    _changeRoom = true;
                
                story = 25;
                
                with (o12__Game)
                {
                    storyHornHead = 2;
                    storyRobbers = 1;
                    storyLever1 = 1;
                    storyLever2 = 1;
                    storyLever3 = 1;
                    storyLever4 = 1;
                    storyLever5 = 1;
                    storyLever6 = 1;
                    
                    for (var _tempPartyNum = 0; _tempPartyNum < numPlayers; _tempPartyNum++)
                    {
                        if (party[_tempPartyNum].type == 2)
                        {
                            for (var _i = 0; _i < 10; _i++)
                                party[_tempPartyNum].skills[_i] = "";
                            
                            scr12_SkillAdd("FORAGE", _tempPartyNum);
                            scr12_SkillAdd("FANG", _tempPartyNum);
                            scr12_SkillAdd("SNAP", _tempPartyNum);
                            scr12_SkillAdd("CRUSH", _tempPartyNum);
                            scr12_SkillAdd("FLURRY", _tempPartyNum);
                            scr12_SkillAdd("KICK", _tempPartyNum);
                            scr12_SkillAdd("LEECH", _tempPartyNum);
                            scr12_SkillAdd("GUST", _tempPartyNum);
                            scr12_SkillAdd("SQUEEZE", _tempPartyNum);
                            scr12_SkillAdd("CAMO", _tempPartyNum);
                        }
                        
                        if (party[_tempPartyNum].type == 4)
                        {
                            for (var _i = 0; _i < 10; _i++)
                                party[_tempPartyNum].skills[_i] = "";
                            
                            scr12_SkillAdd("MINE", _tempPartyNum);
                            scr12_SkillAdd("PILFER", _tempPartyNum);
                            scr12_SkillAdd("STRIKE", _tempPartyNum);
                            scr12_SkillAdd("MULTHIT", _tempPartyNum);
                            scr12_SkillAdd("BERSERK", _tempPartyNum);
                            scr12_SkillAdd("HARDEN", _tempPartyNum);
                            scr12_SkillAdd("LEECH", _tempPartyNum);
                            scr12_SkillAdd("CONCEAL", _tempPartyNum);
                            scr12_SkillAdd("BREAK", _tempPartyNum);
                            scr12_SkillAdd("EXECUTE", _tempPartyNum);
                        }
                    }
                }
                
                for (var _tempNumLevels = 0; _tempNumLevels < 40; _tempNumLevels++)
                {
                    for (var _tempPartyNum = 0; _tempPartyNum < numPlayers; _tempPartyNum++)
                    {
                        if (party[_tempPartyNum].level < 40)
                        {
                            scr12_BattlePartyLevelUp(_tempPartyNum, false);
                            scr12_PartyLevelUpPerks(_tempPartyNum, false);
                        }
                    }
                }
                
                scr12_WarpSetDest(_changeRoom, rm12_Cowboys, area, AREA_LAWBUCK, 1056, 0, 512, 576, 1376, 544, false, false);
            }
            
            instance_destroy();
            exit;
        }
    }
    else
    {
        if (selRow == 0)
            scr12_InvAdd("MEDKIT");
        
        if (selRow == 1)
            scr12_InvAdd("ANTIDOTE");
        
        if (selRow == 2)
            scr12_InvAdd("HOLYWATER");
        
        if (selRow == 3)
            scr12_InvAdd("P.PEAR");
        
        if (selRow == 4)
            scr12_InvAdd("LASSO");
        
        if (selRow == 5)
            scr12_InvAdd("BEDROLLS");
        
        if (selRow == 6)
            scr12_InvAdd("FEATHER");
        
        if (selRow == 7)
            scr12_InvAdd("SALT");
        
        if (selRow == 8)
            scr12_InvAdd("DOGTREAT A");
        
        if (selRow == 9)
            scr12_InvAdd("DOGTREAT D");
        
        if (selRow == 10)
            scr12_InvAdd("DOGTREAT E");
        
        if (selRow == 11)
            scr12_InvAdd("k MINE");
        
        if (selRow == 12)
            scr12_InvAdd("k FOCUS");
        
        if (selRow == 13)
            scr12_InvAdd("a HELLFANG");
        
        if (selRow == 14)
            scr12_InvAdd("c CALAMITY");
        
        if (selRow == 15)
            scr12_InvAdd("d INFERNO");
        
        if (selRow == 16)
            scr12_InvAdd("e TOOTHPIK");
        
        if (selRow == 17)
            scr12_InvAdd("j EAGLE");
        
        if (selRow == 18)
            scr12_InvAdd("f RESIST");
        
        if (selRow == 19)
            scr12_InvAdd("f SHAMAN");
        
        if (selRow == 20)
            scr12_InvAdd("f FOCUS");
        
        if (selRow == 21)
            scr12_InvAdd("g DEMON");
        
        if (selRow == 22)
            scr12_InvAdd("h ROYAL");
        
        if (selRow == 23)
            scr12_InvAdd("i MOCASIN");
        
        if (selRow == 24)
            scr12_InvAdd("ABYSSIDIAN");
    }
}
else if (fire1pressed)
{
    instance_destroy();
}
