if (state == GAMESTATE_BATTLE)
{
    if (substate == GAMESTATE_BATTLE_VICTORY)
    {
        if (!instance_exists(oTextBox))
        {
            if (story >= 26)
            {
                n = 0;
                substate = GAMESTATE_BATTLE_VICTORY_RETURN_TO_MAP;
            }
            else
            {
                n = 0;
                
                for (i = 0; i < numPlayers; i++)
                {
                    if (party[i].hp > 0)
                        n += 1;
                }
                
                for (i = 0; i < numPlayers; i++)
                {
                    if (party[i].hp > 0)
                    {
                        if (n > 0)
                        {
                            party[i].xp += ceil(battleXP / n);
                            
                            if (party[i].xp > 999999)
                                party[i].xp = 999999;
                        }
                    }
                }
                
                if ((teeth + battleTeeth) > 999999)
                    battleTeeth = 999999 - teeth;
                
                scr12_TeethGet(battleTeeth, true);
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_won_teeth", battleTeeth), scrStringVal("battle_won_xp", battleXP), "");
                n = 0;
                substate = GAMESTATE_BATTLE_VICTORY_LEVEL_UP_CHECK;
            }
        }
    }
    else if (substate == GAMESTATE_BATTLE_VICTORY_LEVEL_UP_CHECK)
    {
        if (!instance_exists(oTextBox))
        {
            if (party[n].level < 50 && party[n].xp >= scr12_GetXpNext(party[n].level))
            {
                scrSfx(soundLevelUp, 80);
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_levelup_01", party[n].name), scrStringVal("battle_levelup_02", party[n].level + 1), "");
                substate = GAMESTATE_BATTLE_VICTORY_LEVEL_UP_DISPLAY_STATS;
            }
            else
            {
                substate = GAMESTATE_BATTLE_VICTORY_LEVEL_UP_CHECK_MORE;
            }
        }
    }
    else if (substate == GAMESTATE_BATTLE_VICTORY_LEVEL_UP_DISPLAY_STATS)
    {
        if (!instance_exists(oTextBox))
        {
            scr12_BattlePartyLevelUp(n, true);
            substate = GAMESTATE_BATTLE_VICTORY_LEVEL_UP_DISPLAY_PERKS;
        }
    }
    else if (substate == GAMESTATE_BATTLE_VICTORY_LEVEL_UP_DISPLAY_PERKS)
    {
        if (!instance_exists(oTextBox))
        {
            scr12_PartyLevelUpPerks(n, true);
            
            if (party[n].level >= gardenGoalLevel)
                gardenGoalReached = true;
            
            substate = GAMESTATE_BATTLE_VICTORY_LEVEL_UP_CHECK_MORE;
        }
    }
    else if (substate == GAMESTATE_BATTLE_VICTORY_LEVEL_UP_CHECK_MORE)
    {
        if (!instance_exists(oTextBox))
        {
            if (party[n].level < 50 && party[n].xp >= scr12_GetXpNext(party[n].level))
            {
                substate = GAMESTATE_BATTLE_VICTORY_LEVEL_UP_CHECK;
            }
            else
            {
                n += 1;
                
                if (n > (numPlayers - 1))
                    substate = GAMESTATE_BATTLE_VICTORY_RETURN_TO_MAP;
                else
                    substate = GAMESTATE_BATTLE_VICTORY_LEVEL_UP_CHECK;
            }
        }
    }
    else if (substate == GAMESTATE_BATTLE_VICTORY_RETURN_TO_MAP)
    {
        if (!instance_exists(oTextBox))
        {
            if (fleeing)
            {
                if (playBattleBGM)
                {
                    scr12_MuteBGM();
                    bgmTrig = false;
                }
                
                scrSfx(soundBattleFlee, 60);
                fleeing = false;
            }
            
            with (oGame)
                fadeOut = true;
            
            substate = GAMESTATE_BATTLE_VICTORY_CLEAN_UP;
        }
    }
    else if (substate == GAMESTATE_BATTLE_VICTORY_CLEAN_UP)
    {
        if (oGame.fadeIn)
        {
            scr12_SortPartyByAlive();
            scr12_BattleEndCleanUp(0);
            scr12_BGM();
            
            if (gardenGoalReached)
            {
                scrWin(global.GARDEN_WIN);
                gardenGoalReached = false;
            }
            
            if (story >= 26)
            {
                with (party[0])
                {
                    x = 1520;
                    y = 2704;
                }
                
                with (party[1])
                {
                    x = 1536;
                    y = 2704;
                }
                
                with (party[2])
                {
                    x = 1520;
                    y = 2720;
                }
                
                with (party[3])
                {
                    x = 1536;
                    y = 2720;
                }
                
                state = GAMESTATE_ENDING;
                substate = 0;
            }
        }
    }
    else if (substate == GAMESTATE_BATTLE_GAMEOVER)
    {
        if (!instance_exists(oTextBox))
        {
            scr12_BGM(true);
            scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("battle_died"), 42, 2);
            posseDeaths += 1;
            substate = GAMESTATE_BATTLE_GAMEOVER_FADE_OUT;
        }
    }
    else if (substate == GAMESTATE_BATTLE_GAMEOVER_FADE_OUT)
    {
        if (!instance_exists(oTextBox))
        {
            bgmTrig = false;
            oGame.fadeOut = true;
            substate = GAMESTATE_BATTLE_GAMEOVER_RETURN_TO_MAP;
        }
    }
    else if (substate == GAMESTATE_BATTLE_GAMEOVER_RETURN_TO_MAP)
    {
        if (oGame.fadeIn)
            scr12_BattleEndCleanUp(1);
    }
    else if (substate == 1000)
    {
        if (!instance_exists(oTextBox))
        {
            scr12_BGM(true);
            scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("npc_badbetty_16"), 42, 2);
            substate = 1001;
        }
    }
    else if (substate == 1001)
    {
        if (!instance_exists(oTextBox))
        {
            scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("npc_badbetty_17"), 42, 2);
            miscCount = 128;
            substate = 2000;
            storyBetty = 1;
        }
    }
    else if (substate == 1010)
    {
        if (!instance_exists(oTextBox))
        {
            scr12_BGM(true);
            scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("npc_shapeshift_04"), 42, 2);
            miscCount = 128;
            substate = 2000;
            story = 9;
            scr12_InvRemove("M. MIRROR");
        }
    }
    else if (substate == 1020)
    {
        if (!instance_exists(oTextBox))
        {
            scr12_BGM(true);
            scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("boss_scoria_03"), 42, 2);
            miscCount = 128;
            substate = 2000;
            story = 15;
            scr12_InvRemove("DEVIL HORN");
            
            with (o12_mapLava)
                instance_destroy();
            
            with (o12_mapWorm)
                instance_destroy();
        }
    }
    else if (substate == 1030)
    {
        if (!instance_exists(oTextBox))
        {
            scr12_BGM(true);
            scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("boss_mescalita_02"), 42, 2);
            substate = 1031;
        }
    }
    else if (substate == 1031)
    {
        if (!instance_exists(oTextBox))
        {
            scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("boss_mescalita_03"), 42, 2);
            substate = 1032;
        }
    }
    else if (substate == 1032)
    {
        if (!instance_exists(oTextBox))
        {
            scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("boss_mescalita_04"), 42, 2);
            substate = 1033;
        }
    }
    else if (substate == 1033)
    {
        if (!instance_exists(oTextBox))
        {
            scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("boss_mescalita_05"), 42, 2);
            substate = 1034;
        }
    }
    else if (substate == 1034)
    {
        if (!instance_exists(oTextBox))
        {
            scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("boss_mescalita_06"), 42, 2);
            miscCount = 128;
            substate = 2000;
            story = 16;
        }
    }
    else if (substate == 1040)
    {
        if (!instance_exists(oTextBox))
        {
            scr12_BGM(true);
            scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("boss_hornhead_02"), 42, 2);
            miscCount = 128;
            substate = 2000;
            storyHornHead = 2;
        }
    }
    else if (substate == 1050)
    {
        if (!instance_exists(oTextBox))
        {
            scr12_BGM(true);
            scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("boss_hyenajoe_02"), 42, 2);
            miscCount = 128;
            substate = 2000;
            storyRobbers = 1;
        }
    }
    else if (substate == 1060)
    {
        if (!instance_exists(oTextBox))
        {
            scr12_BGM(true);
            scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("boss_pestilence_02"), 42, 2);
            miscCount = 128;
            substate = 2000;
            story = 18;
        }
    }
    else if (substate == 1070)
    {
        if (!instance_exists(oTextBox))
        {
            scr12_BGM(true);
            scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("boss_war_02"), 42, 2);
            miscCount = 128;
            substate = 2000;
            story = 19;
        }
    }
    else if (substate == 1080)
    {
        if (!instance_exists(oTextBox))
        {
            scr12_BGM(true);
            var _partyCheckFor = scr12_PartyCheckFor(o12__Game.PTYPE_SNIPER);
            
            if (_partyCheckFor < 0)
                scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("boss_famine_02"), 42, 2);
            else
                scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("boss_famine_02b"), 42, 2);
            
            miscCount = 128;
            substate = 2000;
            story = 20;
        }
    }
    else if (substate == 1090)
    {
        if (!instance_exists(oTextBox))
        {
            scr12_BGM(true);
            scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("boss_death_02"), 42, 2);
            substate = 1091;
        }
    }
    else if (substate == 1091)
    {
        if (!instance_exists(oTextBox))
        {
            scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("boss_death_03"), 42, 2);
            substate = 1092;
        }
    }
    else if (substate == 1092)
    {
        if (!instance_exists(oTextBox))
        {
            scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("boss_death_04"), 42, 2);
            substate = 1093;
        }
    }
    else if (substate == 1093)
    {
        if (!instance_exists(oTextBox))
        {
            scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("boss_death_05"), 42, 2);
            miscCount = 128;
            substate = 2000;
            story = 22;
        }
    }
    else if (substate == 1100)
    {
        if (!instance_exists(oTextBox))
        {
            scr12_BGM(true);
            scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("boss_thunderbird_02"), 42, 2);
            miscCount = 128;
            substate = 2000;
            storyThunderbird = 1;
        }
    }
    else if (substate == 1110)
    {
        if (!instance_exists(oTextBox))
        {
            scr12_BGM(true);
            scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("npc_possum_06"), 42, 2);
            miscCount = 128;
            substate = 2000;
            storyAnne = 1;
        }
    }
    else if (substate == 1120)
    {
        if (!instance_exists(oTextBox))
        {
            scr12_BGM(true);
            var cherry = true;
            
            for (i = 0; i < numPlayers; i++)
            {
                if (party[i].hp < 1)
                {
                    cherry = false;
                    break;
                }
            }
            
            if (cherry)
                scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("biggan_06"), 42, 2);
            else
                scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("biggan_06b"), 42, 2);
            
            substate = 1121;
        }
    }
    else if (substate == 1121)
    {
        if (!instance_exists(oTextBox))
        {
            var cherry = true;
            
            for (i = 0; i < numPlayers; i++)
            {
                if (party[i].hp < 1)
                {
                    cherry = false;
                    break;
                }
            }
            
            if (cherry)
                scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("biggan_07"), 42, 2);
            else
                scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("biggan_07b"), 42, 2);
            
            substate = 1122;
        }
    }
    else if (substate == 1122)
    {
        if (!instance_exists(oTextBox))
        {
            scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("biggan_08"), 42, 2);
            substate = 1123;
        }
    }
    else if (substate == 1123)
    {
        if (!instance_exists(oTextBox))
        {
            scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("biggan_09"), 42, 2);
            substate = 1124;
        }
    }
    else if (substate == 1124)
    {
        if (!instance_exists(oTextBox))
        {
            scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("biggan_10"), 42, 2);
            miscCount = 128;
            substate = 2000;
            story = 26;
        }
    }
    else if (substate == 1130)
    {
        if (!instance_exists(oTextBox))
        {
            scr12_BGM(true);
            scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("malus_06"), 42, 2);
            substate = 1131;
        }
    }
    else if (substate == 1131)
    {
        if (!instance_exists(oTextBox))
        {
            scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("malus_07"), 42, 2);
            substate = 1132;
        }
    }
    else if (substate == 1132)
    {
        if (!instance_exists(oTextBox))
        {
            scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("malus_08"), 42, 2);
            substate = 1133;
        }
    }
    else if (substate == 1133)
    {
        if (!instance_exists(oTextBox))
        {
            scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrString("malus_09"), 42, 2);
            miscCount = 128;
            substate = 2000;
            story = 25;
        }
    }
    else if (substate == 2000)
    {
        if (!instance_exists(oTextBox))
        {
            scrSfx(soundBossDie, 80);
            
            with (o12_battleEnemy)
            {
                o12__Game.enemies[battleID] = -4;
                kill = true;
            }
            
            substate = 2001;
        }
    }
    else if (substate == 2001)
    {
        if (miscCount > 0)
        {
            miscCount -= 1;
        }
        else if (!instance_exists(oTextBox))
        {
            if (!instance_exists(o12_battleEnemy))
            {
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrString("battle_victory"), "", "");
                substate = GAMESTATE_BATTLE_VICTORY;
                
                with (o12_battleChar)
                {
                    walkAnimToggle = false;
                    alarm[0] = 20;
                }
                
                if (playBattleBGM)
                    scr12_BGM(true);
            }
        }
    }
}
