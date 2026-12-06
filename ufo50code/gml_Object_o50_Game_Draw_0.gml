var viewx = camera_get_view_x(view_get_camera(0));
var viewy = camera_get_view_y(view_get_camera(0));
scrSetFont(global.fontAvianos);
draw_set_color(c_white);
var powerSprite;

if (POWER_PER_UPGRADE == 2)
    powerSprite = s50_GodPower2;
else
    powerSprite = s50_GodPower;

if (state == STATE_INTRO)
    draw_clear_alpha(c_black, 1);

if (state == STATE_ENDING)
{
    draw_clear_alpha(c_black, 1);
    
    if (subState >= 3)
    {
        for (var i = 0; i < NUM_GODS; i++)
        {
            if (!SCRAMBLED_ACTIONS)
                draw_sprite(s50_Gods, GOD_PORTRAITS[i], viewx + 40 + (64 * i), viewy + 48);
            else
                draw_sprite(s50_GodsScrambled, GOD_PORTRAITS[i], viewx + 40 + (64 * i), viewy + 48);
        }
    }
    
    if (subState == 4)
    {
        scrSetFont(global.fontTall);
        scrStringDrawCenterAltExt(viewx + 192, 144, "the_end", "*", 42, 4);
    }
}

if (state == STATE_SCENARIO_SELECT)
{
    draw_clear_alpha(c_black, 1);
    
    if (subState == 1)
    {
        var leftX = 160;
        var topY = 76;
        
        if (highestScenario >= 0)
            draw_set_color(c_white);
        else
            draw_set_color(global.palette[16]);
        
        if (highestScenario >= 1)
            draw_text(leftX, topY, scrString("scenario_1") + "o");
        else
            draw_text(leftX, topY, scrString("scenario_1"));
        
        if (highestScenario >= 1)
            draw_set_color(c_white);
        else
            draw_set_color(global.palette[16]);
        
        if (highestScenario >= 2)
            draw_text(leftX, topY + 8, scrString("scenario_2") + "o");
        else
            draw_text(leftX, topY + 8, scrString("scenario_2"));
        
        if (highestScenario >= 2)
            draw_set_color(c_white);
        else
            draw_set_color(global.palette[16]);
        
        if (highestScenario >= 3)
            draw_text(leftX, topY + 16, scrString("scenario_3") + "o");
        else
            draw_text(leftX, topY + 16, scrString("scenario_3"));
        
        if (highestScenario >= 3)
        {
            if (highestScenario >= 3)
                draw_set_color(c_white);
            else
                draw_set_color(global.palette[16]);
            
            if (highestScenario >= 4)
                draw_text(leftX, topY + 24, scrString("scenario_4") + "o");
            else
                draw_text(leftX, topY + 24, scrString("scenario_4"));
            
            if (highestScenario >= 4)
                draw_set_color(c_white);
            else
                draw_set_color(global.palette[16]);
            
            if (highestScenario >= 5)
                draw_text(leftX, topY + 32, scrString("scenario_5") + "o");
            else
                draw_text(leftX, topY + 32, scrString("scenario_5"));
            
            if (highestScenario >= 5)
                draw_set_color(c_white);
            else
                draw_set_color(global.palette[16]);
            
            if (highestScenario >= 6)
                draw_text(leftX, topY + 40, scrString("scenario_6") + "o");
            else
                draw_text(leftX, topY + 40, scrString("scenario_6"));
            
            if (highestScenario >= 6)
                draw_set_color(c_white);
            else
                draw_set_color(global.palette[16]);
            
            if (highestScenario >= 7)
                draw_text(leftX, topY + 48, scrString("scenario_7") + "o");
            else
                draw_text(leftX, topY + 48, scrString("scenario_7"));
            
            if (highestScenario >= 7)
                draw_set_color(c_white);
            else
                draw_set_color(global.palette[16]);
            
            if (highestScenario >= 8)
                draw_text(leftX, topY + 56, scrString("scenario_8") + "o");
            else
                draw_text(leftX, topY + 56, scrString("scenario_8"));
        }
        
        draw_sprite(s50_Arrow, flicker20, leftX - 8, topY + (8 * scenarioY));
    }
}

if (state == STATE_LEVEL_GEN)
{
    draw_clear_alpha(c_black, 1);
    
    if (subState == 1)
    {
        draw_sprite(s50_BattleOverWindow, 0, GRID_LEFT, GRID_TOP + 64);
        scrSetFont(global.fontAvianos);
        
        if (numPlayers == 1)
        {
            var sceneString = scrStringExt("get_ready", "*", 18, 4);
            draw_set_color(global.palette[9]);
            draw_text_centered(192, GRID_TOP + 72, sceneString, 8);
        }
        else
        {
            var sceneString = scrStringExt("get_ready", "*", 18, 4);
            draw_set_color(global.palette[9]);
            draw_text_centered(192, GRID_TOP + 72, sceneString, 8);
        }
        
        var instructions;
        
        if (numPlayers == 2 || scenarioY == 0 || custom)
        {
            if (NUM_CONTROL_POINTS == 0)
                instructions = scrStringExt("how_to_win", CASTLES_TO_WIN, 60, 0);
            else
                instructions = scrStringExt("how_to_win_alt", CASTLES_TO_WIN, 60, 0);
        }
        else
        {
            instructions = scrStringVal("scenario_desc_" + string(scenarioY + 1), GOD_NAMES[AI_EXTRA_BLESSING]);
        }
        
        scrSetFont(global.fontAvianos);
        draw_set_color(c_white);
        draw_text_ext(GRID_LEFT + 16, GRID_TOP + 88, instructions, 8, 160);
    }
}

if (state == STATE_CUSTOM)
{
    scrFillScreen(0);
    
    if (subState == 1)
    {
        draw_set_color(c_white);
        scrSetFont(global.fontTall);
        scrStringDrawCE(192, 8, "custom_title", 4);
        scrSetFont(global.fontAvianos);
        scrStringDraw(56, 32, "custom_match_type");
        scrStringDraw(56, 48, "custom_ai_difficulty");
        scrStringDraw(56, 64, "custom_fog_setting");
        scrStringDraw(56, 80, "custom_ancestors");
        scrStringDraw(56, 96, "custom_first_player");
        scrStringDraw(56, 112, "custom_second_player_bonus");
        scrStringDraw(56, 128, "custom_map_fairness");
        scrStringDraw(56, 144, "custom_mountains");
        scrStringDraw(56, 160, "custom_castles");
        scrStringDraw(56, 176, "custom_seventh_flag");
        scrStringDraw(56, 192, "custom_start");
        scrStringDraw(224, 32, "setting_match_type_" + string(matchType));
        scrStringDrawVal(224, 48, "setting_ai_difficulty_" + string(min(aiDifficulty, 3)), aiDifficulty - 2);
        scrStringDraw(224, 64, "setting_fog_setting_" + string(fogOfWar));
        scrStringDraw(224, 80, "setting_ancestors_" + string(ancestors));
        scrStringDraw(224, 96, "setting_first_player_" + string(firstPlayer));
        scrStringDrawVal(224, 112, "setting_second_player_bonus", secondPlayerBonus);
        scrStringDraw(224, 128, "setting_map_fairness_" + string(mapBalance));
        
        if (NUM_MOUNTAINS <= 8)
            draw_text(224, 144, string(NUM_MOUNTAINS));
        else
            scrStringDraw(224, 144, "setting_random");
        
        if (NUM_CONTROL_POINTS <= 4)
            draw_text(224, 160, string(6 - NUM_CONTROL_POINTS) + "/" + string(NUM_CONTROL_POINTS));
        else
            scrStringDraw(224, 160, "setting_random");
        
        if (SEVENTH_FLAG_CUSTOM[seventhFlagIndex] == -1)
            draw_text(224, 176, scrString("setting_seventh_flag_1"));
        else
            draw_text(224, 176, scrStringVal("setting_seventh_flag_2", SEVENTH_FLAG_CUSTOM[seventhFlagIndex]));
        
        draw_sprite(s50_Arrow, flicker20, 48, 32 + (titleY * 16));
    }
}

if (state == STATE_FOG_WARNING)
{
    draw_clear_alpha(c_black, 1);
    draw_sprite(s50_BattleOverWindow, 0, GRID_LEFT, GRID_TOP + 64);
    scrSetFont(global.fontTall);
    
    if (player == 1)
        draw_set_color(global.palette[9]);
    
    if (player == 2)
        draw_set_color(global.palette[4]);
    
    scrStringDrawCenterAltExt(192, GRID_TOP + 72, "whose_turn", player, 20, 4);
    scrSetFont(global.fontAvianos);
    draw_set_color(c_white);
    var instructString = scrStringExt("look_away", !(player - 1) + 1, 40, 0);
    draw_text_ext(GRID_LEFT + 16, GRID_TOP + 96, instructString, 8, 160);
}

if (state == STATE_START_TURN || state == STATE_END_TURN || state == STATE_GOD_SELECT || state == STATE_ACTIONS || (state == STATE_COMBAT && subState == 0) || state == STATE_END_COMBAT || state == STATE_END_BATTLE)
{
    draw_clear_alpha(c_black, 1);
    
    if (state == STATE_END_BATTLE && subState == 2)
        exit;
    
    draw_set_color(c_white);
    scrSetFont(global.fontAvianos);
    
    for (var i = 0; i < GRID_X_NUM; i++)
    {
        for (var j = 0; j < GRID_Y_NUM; j++)
        {
            var loc = map[i][j];
            draw_sprite(s50_Owner, loc.owner, GRID_LEFT + (GRID_WIDTH * i), GRID_TOP + (GRID_HEIGHT * j));
            draw_sprite(s50_Terrain, abs(loc.terrain), GRID_LEFT + (GRID_WIDTH * i), GRID_TOP + (GRID_HEIGHT * j));
            
            if (loc.terrain <= 2)
            {
                var flagLevel;
                
                if (loc.owner)
                    flagLevel = flagCounter[loc.owner];
                else
                    flagLevel = 0;
                
                if (flagLevel && flicker8 && state == STATE_END_TURN && subState == 3)
                    flagLevel--;
                
                draw_sprite(s50_Terrain, 9 + flagLevel, GRID_LEFT + (GRID_WIDTH * i), GRID_TOP + (GRID_HEIGHT * j));
            }
            
            if (seventhFlagTimer != -1 && i == seventhFlagX && j == seventhFlagY)
            {
                if (state == STATE_END_TURN && subState == 1.6)
                {
                    if (flicker8)
                    {
                        if (NUM_CONTROL_POINTS == 0)
                            draw_sprite(s50_Terrain, loc.owner, GRID_LEFT + (GRID_WIDTH * i), GRID_TOP + (GRID_HEIGHT * j));
                        
                        draw_sprite(s50_Terrain, 9, GRID_LEFT + (GRID_WIDTH * i), GRID_TOP + (GRID_HEIGHT * j));
                    }
                }
                else if (flicker8 || state != STATE_END_TURN || subState != 1.7)
                {
                    if (seventhFlagTimer > SEVENTH_FLAG_NOTIFY)
                    {
                        draw_text(GRID_LEFT + (GRID_WIDTH * i) + 24, GRID_TOP + (GRID_HEIGHT * j), ICON_CLOCK_2);
                        draw_set_color(global.palette[16]);
                    }
                    else
                    {
                        draw_text(GRID_LEFT + (GRID_WIDTH * i) + 24, GRID_TOP + (GRID_HEIGHT * j), ICON_CLOCK);
                    }
                    
                    draw_text_bg(GRID_LEFT + (GRID_WIDTH * i) + 32, GRID_TOP + (GRID_HEIGHT * j), "00", 0, 8, 8, false, false);
                    
                    if (seventhFlagTimer > 9)
                        draw_text_bg(GRID_LEFT + (GRID_WIDTH * i) + 32, GRID_TOP + (GRID_HEIGHT * j), string(seventhFlagTimer), 0, 8, 8, false, false);
                    else
                        draw_text_bg(GRID_LEFT + (GRID_WIDTH * i) + 40, GRID_TOP + (GRID_HEIGHT * j), string(seventhFlagTimer), 0, 8, 8, false, false);
                    
                    draw_set_color(c_white);
                }
            }
            
            if (loc.frozen)
                draw_text(GRID_LEFT + (GRID_WIDTH * i) + 24, GRID_TOP + (GRID_HEIGHT * j), MIR_FX_ICONS[FREEZE]);
            
            if (REVEAL_BUILDINGS)
            {
                var xShift = 0;
                
                for (var k = 0; k < NUM_BUILDINGS; k++)
                {
                    for (var numOfThisType = loc.buildings[k]; numOfThisType; numOfThisType--)
                    {
                        if (newBuildTimer && newBuildType == k && newBuildX == i && newBuildY == j)
                        {
                            newBuildTimer--;
                            
                            if (!flicker20)
                                draw_text(GRID_LEFT + (GRID_WIDTH * i) + 24 + xShift, GRID_TOP + (GRID_HEIGHT * j) + 32, BLD_ICONS[k]);
                        }
                        else
                        {
                            draw_text(GRID_LEFT + (GRID_WIDTH * i) + 24 + xShift, GRID_TOP + (GRID_HEIGHT * j) + 32, BLD_ICONS[k]);
                        }
                        
                        xShift += 8;
                    }
                }
            }
            
            if (loc.revealed || (loc.owner == player && numPlayers == 2 && !combatFlash && state != STATE_END_COMBAT && state != STATE_END_TURN) || (loc.owner == 1 && numPlayers == 1) || !fogOfWar)
            {
                var xShift = 0;
                
                for (k = 0; k < NUM_BUILDINGS; k++)
                {
                    for (var numOfThisType = loc.buildings[k]; numOfThisType; numOfThisType--)
                    {
                        if (newBuildTimer && newBuildType == k && newBuildX == i && newBuildY == j)
                        {
                            newBuildTimer--;
                            
                            if (!flicker20)
                                draw_text(GRID_LEFT + (GRID_WIDTH * i) + 24 + xShift, GRID_TOP + (GRID_HEIGHT * j) + 32, BLD_ICONS[k]);
                        }
                        else
                        {
                            draw_text(GRID_LEFT + (GRID_WIDTH * i) + 24 + xShift, GRID_TOP + (GRID_HEIGHT * j) + 32, BLD_ICONS[k]);
                        }
                        
                        xShift += 8;
                    }
                }
                
                xShift = 0;
                var k = NUM_RESOURCES - 1;
                
                while (k >= 0)
                {
                    if (loc.resources[k])
                    {
                        if (loc.owner == player)
                        {
                            if (!flicker20)
                                draw_text(GRID_LEFT + (GRID_WIDTH * i) + 40 + xShift, GRID_TOP + (GRID_HEIGHT * j) + 32, RES_ICONS[k]);
                        }
                        else
                        {
                            draw_text(GRID_LEFT + (GRID_WIDTH * i) + 40 + xShift, GRID_TOP + (GRID_HEIGHT * j) + 32, RES_ICONS[k]);
                        }
                        
                        xShift -= 8;
                    }
                    
                    k--;
                }
                
                var yPos = 0;
                
                for (k = 0; k < NUM_UNITS; k++)
                {
                    if (loc.units[k])
                    {
                        if (!loc.frozen)
                        {
                            if (loc.unitFlashTimer[k])
                            {
                                if (!flicker20)
                                    draw_text(GRID_LEFT + (GRID_WIDTH * i), GRID_TOP + (GRID_HEIGHT * j) + (yPos * 8), UNIT_ICONS[k] + string(loc.units[k]));
                                
                                draw_sprite(s50_Units, k, GRID_LEFT + (GRID_WIDTH * i) + 24, GRID_TOP + (GRID_HEIGHT * j));
                            }
                            else
                            {
                                draw_text(GRID_LEFT + (GRID_WIDTH * i), GRID_TOP + (GRID_HEIGHT * j) + (yPos * 8), UNIT_ICONS[k] + string(loc.units[k]));
                            }
                            
                            yPos++;
                        }
                        else
                        {
                            if (loc.unitFlashTimer[k])
                            {
                                if (!flicker20)
                                {
                                    draw_text(GRID_LEFT + (GRID_WIDTH * i), GRID_TOP + (GRID_HEIGHT * j) + (yPos * 8), UNIT_ICONS_FROZEN[k]);
                                    draw_set_color(global.palette[4]);
                                    draw_text(GRID_LEFT + (GRID_WIDTH * i) + 8, GRID_TOP + (GRID_HEIGHT * j) + (yPos * 8), string(loc.units[k]));
                                    draw_set_color(c_white);
                                }
                                
                                draw_sprite(s50_Units, k, GRID_LEFT + (GRID_WIDTH * i) + 24, GRID_TOP + (GRID_HEIGHT * j));
                            }
                            else
                            {
                                draw_text(GRID_LEFT + (GRID_WIDTH * i), GRID_TOP + (GRID_HEIGHT * j) + (yPos * 8), UNIT_ICONS_FROZEN[k]);
                                draw_set_color(global.palette[4]);
                                draw_text(GRID_LEFT + (GRID_WIDTH * i) + 8, GRID_TOP + (GRID_HEIGHT * j) + (yPos * 8), string(loc.units[k]));
                                draw_set_color(c_white);
                            }
                            
                            yPos++;
                        }
                    }
                    
                    loc.unitFlashTimer[k]--;
                }
            }
            else if (!loc.owner)
            {
                var xShift = 0;
                var k = NUM_RESOURCES - 1;
                
                while (k >= 0)
                {
                    if (loc.resources[k])
                    {
                        draw_text(GRID_LEFT + (GRID_WIDTH * i) + 40 + xShift, GRID_TOP + (GRID_HEIGHT * j) + 32, RES_ICONS[k]);
                        xShift -= 8;
                    }
                    
                    k--;
                }
            }
            else
            {
                for (var k = 0; k < NUM_UNITS; k++)
                    loc.unitFlashTimer[k]--;
                
                draw_text(GRID_LEFT + (GRID_WIDTH * i), GRID_TOP + (GRID_HEIGHT * j), "?");
            }
            
            if (controller == 3 && !fogOfWar && !custom)
            {
                draw_set_color(c_green);
                draw_text(GRID_LEFT + (GRID_WIDTH * i) + 24, GRID_TOP + (GRID_HEIGHT * j) + 16, string(ownValue[i][j]));
                draw_set_color(c_blue);
                draw_text(GRID_LEFT + (GRID_WIDTH * i) + 24, GRID_TOP + (GRID_HEIGHT * j) + 24, string(harassValue[i][j]));
                draw_set_color(c_white);
                
                if (aiKnowledge[i][j])
                    draw_text(GRID_LEFT + (GRID_WIDTH * i) + 32, GRID_TOP + (GRID_HEIGHT * j) + 24, "!");
                
                draw_text(360, 0, string(oppMainUnit));
            }
        }
    }
    
    if ((fogOfWar == false && !custom) || controller != 3)
    {
        var OFF_COLOR = 24;
        
        if (selectMode == 1)
        {
            if (!flicker20)
                scr50_DrawSelector(selX, selY, global.palette[14]);
            else
                scr50_DrawSelector(selX, selY, global.palette[OFF_COLOR]);
        }
        else if (selectMode == 2)
        {
            scr50_DrawSelector(selX, selY, global.palette[6]);
        }
        else if (selectMode == 3)
        {
            scr50_DrawSelector(fromX, fromY, global.palette[6]);
            
            if (!flicker20)
                scr50_DrawSelector(selX, selY, global.palette[14]);
            else
                scr50_DrawSelector(selX, selY, global.palette[OFF_COLOR]);
        }
        else if (selectMode == 4)
        {
            scr50_DrawSelector(fromX, fromY, global.palette[6]);
            scr50_DrawSelector(selX, selY, global.palette[6]);
        }
        
        draw_set_color(c_white);
        scrSetFont(global.fontAvianos);
    }
    
    for (var i = 0; i < GRID_X_NUM; i++)
    {
        for (var j = 0; j < GRID_Y_NUM; j++)
        {
            if (map[i][j].sparkleTimer)
            {
                if ((map[i][j].sparkleTimer % 4) == 0)
                {
                    repeat (4)
                    {
                        var xPos = scrIRandomRange(GRID_LEFT + (GRID_WIDTH * i), (GRID_LEFT + (GRID_WIDTH * i) + GRID_WIDTH) - 8);
                        var yPos = scrIRandomRange(GRID_TOP + (GRID_HEIGHT * j), (GRID_TOP + (GRID_HEIGHT * j) + GRID_HEIGHT) - 8);
                        scrFX(s50_StarFX, 0.3, scrQuantize(xPos, 8), scrQuantize(yPos, 8));
                    }
                }
                
                map[i][j].sparkleTimer--;
            }
        }
    }
    
    if (combatFlash)
    {
        if (!flicker20)
        {
            draw_sprite(s50_Combat, 0, GRID_LEFT + (GRID_WIDTH * fromX) + 24, GRID_TOP + (GRID_HEIGHT * fromY) + 16);
            draw_sprite(s50_Combat, 1, GRID_LEFT + (GRID_WIDTH * selX) + 24, GRID_TOP + (GRID_HEIGHT * selY) + 16);
        }
    }
    
    if ((numPlayers == 2 && fogOfWar && !combatFlash && state != STATE_END_COMBAT && state != STATE_END_TURN) || (numPlayers == 1 && fogOfWar && player == 1) || (numPlayers == 1 && !fogOfWar && (player == 1 || !custom)) || (numPlayers == 2 && !fogOfWar) || aiVersus)
    {
        if ((state == STATE_GOD_SELECT && subState == 4) || (state == STATE_ACTIONS && subState == (200 + (10 * OFFERING) + 3)))
        {
            if (flicker20)
                draw_sprite(s50_LeftHUDFlash, upgradeIndex + 1, HUD_LEFT + hudShiftX, 0);
            else
                draw_sprite(s50_LeftHUD, upgradeIndex + 1, HUD_LEFT + hudShiftX, 0);
        }
        else
        {
            draw_sprite(s50_LeftHUD, actionHighlight, HUD_LEFT + hudShiftX, 0);
        }
        
        if (numPlayers == 2)
        {
            if (player == 1)
                draw_set_color(global.palette[9]);
            
            if (player == 2)
                draw_set_color(global.palette[4]);
            
            if (global.language != global.LANG_JAPANESE)
                draw_text(HUD_LEFT + hudShiftX + 8, 0, "P" + string(player));
            else
                draw_text(HUD_LEFT + hudShiftX + 8, 0, string(player) + "P");
            
            draw_set_color(c_white);
        }
        
        var currGod = god;
        
        if (subState == (200 + (10 * OFFERING) + 3) || subState == (200 + (10 * OFFERING) + 4))
            currGod = mirX;
        
        if (godAvail[currGod] >= GOD_COOLDOWN || subState == (200 + (10 * OFFERING) + 3) || subState == (200 + (10 * OFFERING) + 4))
        {
            if (!SCRAMBLED_ACTIONS)
                draw_sprite(s50_Gods, GOD_PORTRAITS[currGod], HUD_LEFT + hudShiftX + 16, 8);
            else
                draw_sprite(s50_GodsScrambled, GOD_PORTRAITS[currGod], HUD_LEFT + hudShiftX + 16, 8);
            
            var powerFrame = godPower[player][currGod];
            
            if (godPowerFlicker)
            {
                godPowerFlicker--;
                draw_sprite(powerSprite, powerFrame - flicker8, HUD_LEFT + hudShiftX + 64, 8);
            }
            else
            {
                draw_sprite(powerSprite, powerFrame, HUD_LEFT + hudShiftX + 64, 8);
            }
        }
        else
        {
            draw_sprite(s50_GodsExhausted, GOD_PORTRAITS[currGod], HUD_LEFT + hudShiftX + 16, 8);
            draw_sprite(powerSprite, 0, HUD_LEFT + hudShiftX + 64, 8);
        }
        
        draw_text((HUD_TEXT_CENTER + hudShiftX) - 32, 56, GOD_NAMES[currGod]);
        
        if (state == STATE_GOD_SELECT && subState == 1)
        {
            draw_sprite(s50_Arrow, (2 * LEFT) + flicker20, HUD_LEFT + hudShiftX + 8, 32);
            draw_sprite(s50_Arrow, (2 * RIGHT) + flicker20, HUD_LEFT + hudShiftX + 72, 32);
        }
        
        var displaySeeds = resources[player][SEEDS] - resourceDelta[player][SEEDS];
        var displayWorkers = resources[player][WORKERS] - resourceDelta[player][WORKERS];
        var displayFossils = resources[player][FOSSILS] - resourceDelta[player][FOSSILS];
        var str;
        
        if (displaySeeds < 10)
            str = RES_ICONS[SEEDS] + string(displaySeeds) + "  " + RES_ICONS[FOSSILS] + string(displayFossils) + " " + RES_ICONS[WORKERS] + string(displayWorkers);
        else
            str = RES_ICONS[SEEDS] + string(displaySeeds) + " " + RES_ICONS[FOSSILS] + string(displayFossils) + " " + RES_ICONS[WORKERS] + string(displayWorkers);
        
        draw_text(HUD_TEXT_LEFT + hudShiftX, 200, str);
        var prog = godPrograms[player][currGod];
        
        if (verify(prog))
        {
            for (var i = 0; i < prog.NUM_ACTIONS; i++)
            {
                var act = prog.actions[i];
                
                if (verify(act))
                {
                    var yStart = ACTION_TOP + (ACTION_HEIGHT * i);
                    var actionName = ACT_NAMES[act.type];
                    
                    if (act.level == 1)
                        actionName += "p";
                    
                    if (act.level == 2)
                        actionName += "pp";
                    
                    if (act.type == PRODUCE)
                    {
                        draw_text(HUD_TEXT_LEFT + hudShiftX, yStart, actionName);
                        
                        for (var j = 0; j < act.NUM_STEPS; j++)
                        {
                            var resAmount = act.params[j][0];
                            var resType = act.params[j][1];
                            var resMultiplier = act.params[j][2];
                            
                            if (resAmount != -1)
                            {
                                str = "+" + string(resAmount) + RES_ICONS[resType];
                                
                                if (resMultiplier != -1)
                                    str += (" / " + BLD_ICONS[resMultiplier]);
                                
                                draw_text_bg(HUD_TEXT_LEFT + hudShiftX + 8, yStart + (8 * j) + 8, str, 0, 8, 8, 0);
                            }
                        }
                    }
                    
                    if (act.type == RECRUIT)
                    {
                        draw_text(HUD_TEXT_LEFT + hudShiftX, yStart, actionName);
                        
                        for (var j = 0; j < act.NUM_STEPS; j++)
                        {
                            var unitType = act.params[j][0];
                            var unitCost = act.params[j][1];
                            var unitCostRes = act.params[j][2];
                            
                            if (unitType != -1)
                            {
                                str = string(unitCost) + RES_ICONS[unitCostRes];
                                
                                if (unitCost < 10)
                                    str += " ";
                                
                                str += ("> " + UNIT_ICONS[unitType]);
                                draw_text_bg(HUD_TEXT_LEFT + hudShiftX + 8, yStart + (8 * j) + 8, str, 0, 8, 8, 0);
                            }
                        }
                    }
                    
                    if (act.type == BUILD)
                    {
                        draw_text(HUD_TEXT_LEFT + hudShiftX, yStart, actionName);
                        
                        for (var j = 0; j < act.NUM_STEPS; j++)
                        {
                            var bldType = act.params[j][0];
                            var bldCost = act.params[j][1];
                            var bldCostRes = act.params[j][2];
                            
                            if (bldType != -1)
                            {
                                str = string(bldCost) + RES_ICONS[bldCostRes] + " > " + BLD_ICONS[bldType];
                                draw_text_bg(HUD_TEXT_LEFT + hudShiftX + 8, yStart + (8 * j) + 8, str, 0, 8, 8, 0);
                            }
                        }
                    }
                    
                    if (act.type == MOVE)
                    {
                        draw_text(HUD_TEXT_LEFT + hudShiftX, yStart, actionName);
                        var moveDiagonal = act.params[0][MOVE_DIAGONAL];
                        var mountainCross = act.params[0][MOVE_MOUNTAIN];
                        var attackAdvantage = act.params[0][MOVE_ATTACK];
                        var yShift = 8;
                        
                        if (mountainCross != -1 && act.actionID == 10)
                        {
                            if (mountainCross == 1)
                            {
                                draw_set_color(c_white);
                                draw_text(HUD_TEXT_LEFT + hudShiftX + 8, yStart + yShift, scrStringExt("move_across_mountain", "*", 8, 0));
                            }
                            else if (SCRAMBLED_ACTIONS)
                            {
                                draw_set_color(global.palette[30]);
                                draw_text(HUD_TEXT_LEFT + hudShiftX + 8, yStart + yShift, scrStringExt("move_across_mountain", "*", 8, 0));
                            }
                            
                            yShift += 8;
                        }
                        
                        if (moveDiagonal != -1)
                        {
                            if (moveDiagonal == 1)
                            {
                                draw_set_color(c_white);
                                draw_text(HUD_TEXT_LEFT + hudShiftX + 8, yStart + yShift, scrStringExt("move_diagonal", "*", 8, 0));
                            }
                            else if (SCRAMBLED_ACTIONS)
                            {
                                draw_set_color(global.palette[30]);
                                draw_text(HUD_TEXT_LEFT + hudShiftX + 8, yStart + yShift, scrStringExt("move_diagonal", "*", 8, 0));
                            }
                            
                            yShift += 8;
                        }
                        
                        if (attackAdvantage != -1)
                        {
                            if (attackAdvantage == 1)
                            {
                                draw_set_color(c_white);
                                draw_text(HUD_TEXT_LEFT + hudShiftX + 8, yStart + yShift, scrStringExt("move_attack_bonus", "*", 8, 0));
                                yShift += 8;
                                draw_text(HUD_TEXT_LEFT + hudShiftX + 8, yStart + yShift, scrStringExt("move_attack_bonus_2", "*", 8, 0));
                            }
                            else if (SCRAMBLED_ACTIONS)
                            {
                                draw_set_color(global.palette[30]);
                                draw_text(HUD_TEXT_LEFT + hudShiftX + 8, yStart + yShift, scrStringExt("move_attack_bonus", "*", 8, 0));
                                yShift += 8;
                                draw_text(HUD_TEXT_LEFT + hudShiftX + 8, yStart + yShift, scrStringExt("move_attack_bonus_2", "*", 8, 0));
                            }
                            
                            yShift += 8;
                        }
                        
                        if (mountainCross != -1 && act.actionID == 3)
                        {
                            if (mountainCross == 1)
                            {
                                draw_set_color(c_white);
                                draw_text(HUD_TEXT_LEFT + hudShiftX + 8, yStart + yShift, scrStringExt("move_across_mountain", "*", 8, 0));
                            }
                            else if (SCRAMBLED_ACTIONS)
                            {
                                draw_set_color(global.palette[30]);
                                draw_text(HUD_TEXT_LEFT + hudShiftX + 8, yStart + yShift, scrStringExt("move_across_mountain", "*", 8, 0));
                            }
                            
                            yShift += 8;
                        }
                        
                        draw_set_color(c_white);
                    }
                    
                    if (act.type == MIRACLE)
                    {
                        draw_text(HUD_TEXT_LEFT + hudShiftX, yStart, actionName);
                        
                        for (var j = 0; j < act.NUM_STEPS; j++)
                        {
                            var mirType = act.params[j][0];
                            var mirCost = act.params[j][1];
                            var mirCostRes = act.params[j][2];
                            
                            if (mirType != -1)
                            {
                                str = string(mirCost) + RES_ICONS[mirCostRes] + " > " + MIR_ICONS[mirType];
                                draw_text_bg(HUD_TEXT_LEFT + hudShiftX + 8, yStart + (8 * j) + 8, str, 0, 8, 8, 0);
                            }
                        }
                    }
                    
                    if (act.type == TRADE)
                    {
                        draw_text(HUD_TEXT_LEFT + hudShiftX, yStart, actionName);
                        
                        for (var j = 0; j < act.NUM_STEPS; j++)
                        {
                            var tradeAvail = act.params[j][0];
                            var resCost = act.params[j][1];
                            var resType = act.params[j][2];
                            var resCost2 = act.params[j][3];
                            var resType2 = act.params[j][4];
                            
                            if (tradeAvail == true)
                            {
                                str = string(resCost) + RES_ICONS[resType] + " > " + string(resCost2) + RES_ICONS[resType2];
                                draw_text_bg(HUD_TEXT_LEFT + hudShiftX + 8, yStart + (8 * j) + 8, str, 0, 8, 8, 0);
                            }
                        }
                    }
                    
                    if (act.type == MUSTER)
                    {
                        draw_text(HUD_TEXT_LEFT + hudShiftX, yStart, actionName);
                        
                        for (var j = 0; j < act.NUM_STEPS; j++)
                        {
                            var unitAmount = act.params[j][0];
                            var unitType = act.params[j][1];
                            var resMultiplier = act.params[j][2];
                            
                            if (unitAmount != -1)
                            {
                                str = "+" + string(unitAmount) + UNIT_ICONS[unitType];
                                
                                if (resMultiplier != -1)
                                    str += (" / " + BLD_ICONS[resMultiplier]);
                                
                                draw_text_bg(HUD_TEXT_LEFT + hudShiftX + 8, yStart + (8 * j) + 8, str, 0, 8, 8, 0);
                            }
                        }
                    }
                }
            }
            
            if (nextActionPrompt)
                draw_sprite(s50_Okay, flicker20, (HUD_LEFT + hudShiftX + HUD_WIDTH) - 16, (ACTION_TOP + (ACTION_HEIGHT * actionIndex) + ACTION_HEIGHT) - 8);
            
            if (subChoice)
            {
                var act = prog.actions[actionIndex];
                
                if (verify(act))
                {
                    var i;
                    
                    for (i = 0; i < act.NUM_STEPS; i++)
                    {
                        if (act.params[i][0] == -1)
                            break;
                    }
                    
                    var doneY = i;
                    draw_text(HUD_TEXT_LEFT + hudShiftX + 8, ACTION_TOP + (ACTION_HEIGHT * actionIndex) + (8 * doneY) + 8, scrString("done"));
                    
                    if (i == 3)
                        draw_line(HUD_TEXT_LEFT + hudShiftX + 7, ACTION_TOP + (ACTION_HEIGHT * actionIndex) + (8 * i) + 8 + 7, HUD_TEXT_LEFT + hudShiftX + 72, ACTION_TOP + (ACTION_HEIGHT * actionIndex) + (8 * i) + 8 + 7);
                    
                    if (subChoice == 1)
                        draw_sprite(s50_Arrow, RIGHT + flicker20, HUD_TEXT_LEFT + hudShiftX, ACTION_TOP + (ACTION_HEIGHT * actionIndex) + (8 * subY) + 8);
                    
                    if (subChoice == 2)
                    {
                        draw_sprite(s50_Arrow, RIGHT + flicker20, HUD_TEXT_LEFT + hudShiftX, ACTION_TOP + (ACTION_HEIGHT * actionIndex) + (8 * subY) + 8);
                        
                        if (subY != doneY)
                        {
                            var mirIndex = act.params[subY][0];
                            draw_sprite(s50_ActionWindow, 0, HUD_LEFT + hudShiftX + HUD_WIDTH + 8, (ACTION_TOP + (ACTION_HEIGHT * actionIndex)) - 8);
                            draw_sprite(s50_Miracles, mirIndex, HUD_LEFT + hudShiftX + HUD_WIDTH + 16, ACTION_TOP + (ACTION_HEIGHT * actionIndex));
                            draw_set_color(global.palette[14]);
                            draw_text(HUD_LEFT + hudShiftX + HUD_WIDTH + 56, ACTION_TOP + (ACTION_HEIGHT * actionIndex), MIR_NAMES[mirIndex]);
                            draw_set_color(c_white);
                            draw_text_ext(HUD_LEFT + hudShiftX + HUD_WIDTH + 56, ACTION_TOP + (ACTION_HEIGHT * actionIndex) + 8, MIR_DESC[mirIndex], 8, 128);
                        }
                    }
                    
                    if (subChoice == 3)
                    {
                    }
                    
                    if (subChoice == 4)
                        draw_sprite(s50_Arrow, RIGHT, HUD_TEXT_LEFT + hudShiftX, ACTION_TOP + (ACTION_HEIGHT * actionIndex) + (8 * subY) + 8);
                }
            }
            
            if (mirChoice)
            {
                draw_sprite(s50_ActionWindow, 1, HUD_LEFT + hudShiftX + HUD_WIDTH + 8, (ACTION_TOP + (ACTION_HEIGHT * actionIndex)) - 8);
                
                for (var i = 0; i < NUM_GODS; i++)
                {
                    if (!SCRAMBLED_ACTIONS)
                        draw_sprite(s50_GodsSmall, GOD_PORTRAITS[i], HUD_LEFT + hudShiftX + HUD_WIDTH + 16 + (48 * i), ACTION_TOP + (ACTION_HEIGHT * actionIndex));
                    else
                        draw_sprite(s50_GodsSmallScrambled, GOD_PORTRAITS[i], HUD_LEFT + hudShiftX + HUD_WIDTH + 16 + (48 * i), ACTION_TOP + (ACTION_HEIGHT * actionIndex));
                    
                    draw_sprite(s50_GodPower3, godPower[player][i], HUD_LEFT + hudShiftX + HUD_WIDTH + 48 + (48 * i), ACTION_TOP + (ACTION_HEIGHT * actionIndex));
                }
                
                if (!flicker20 || subState == (200 + (10 * OFFERING) + 2))
                {
                    draw_set_color(global.palette[14]);
                    draw_rectangle(HUD_LEFT + hudShiftX + HUD_WIDTH + 16 + (48 * mirX), ACTION_TOP + (ACTION_HEIGHT * actionIndex), HUD_LEFT + hudShiftX + HUD_WIDTH + 16 + (48 * mirX) + 31, ACTION_TOP + (ACTION_HEIGHT * actionIndex) + 31, true);
                    draw_rectangle(HUD_LEFT + hudShiftX + HUD_WIDTH + 16 + (48 * mirX) + 1, ACTION_TOP + (ACTION_HEIGHT * actionIndex) + 1, HUD_LEFT + hudShiftX + HUD_WIDTH + 16 + (48 * mirX) + 30, ACTION_TOP + (ACTION_HEIGHT * actionIndex) + 30, true);
                    draw_set_color(c_white);
                }
            }
        }
    }
    else
    {
        draw_sprite(s50_MiniHUD, actionHighlight, HUD_LEFT + hudShiftX, 0);
        
        if (godAvail[god] >= GOD_COOLDOWN)
        {
            if (!SCRAMBLED_ACTIONS)
                draw_sprite(s50_Gods, GOD_PORTRAITS[god], HUD_LEFT + hudShiftX + 16, 8);
            else
                draw_sprite(s50_GodsScrambled, GOD_PORTRAITS[god], HUD_LEFT + hudShiftX + 16, 8);
            
            if (godPowerFlicker)
            {
                godPowerFlicker--;
                draw_sprite(powerSprite, godPower[player][god] - flicker8, HUD_LEFT + hudShiftX + 64, 8);
            }
            else
            {
                draw_sprite(powerSprite, godPower[player][god], HUD_LEFT + hudShiftX + 64, 8);
            }
        }
        else
        {
            draw_sprite(s50_GodsExhausted, GOD_PORTRAITS[god], HUD_LEFT + hudShiftX + 16, 8);
            draw_sprite(powerSprite, 0, HUD_LEFT + hudShiftX + 64, 8);
        }
        
        draw_text((HUD_TEXT_CENTER + hudShiftX) - 32, 56, string_even(GOD_NAMES[god], 4));
    }
    
    draw_set_color(c_white);
    draw_text(GRID_LEFT, 200, scrMessageWrite(2));
    
    if ((fogOfWar == false && !custom) || controller != 3)
    {
        if (transfer)
        {
            var fromLoc = map[fromX][fromY];
            var availUnits = 0;
            
            for (var i = 0; i < NUM_UNITS; i++)
            {
                if (fromLoc.units[i])
                    availUnits++;
            }
            
            var windowHeight = 32 + (32 * availUnits);
            var windowTop = scrQuantize((216 - windowHeight) / 2, 8) + TRANS_TOP;
            draw_sprite(s50_TransferWindow, 0, TRANS_LEFT, windowTop);
            
            for (var i = 0; i < availUnits; i++)
                draw_sprite(s50_TransferWindow, 1, TRANS_LEFT, windowTop + 24 + (32 * i));
            
            draw_sprite(s50_TransferWindow, 2, TRANS_LEFT, windowTop + 24 + (32 * availUnits));
            draw_text(TRANS_LEFT + 8, windowTop + 8, "STAY");
            draw_text(TRANS_LEFT + 104, windowTop + 8, "MOVE");
            draw_sprite(s50_All, 0, TRANS_LEFT + 56, windowTop + 8);
            
            if (transY == NUM_UNITS)
            {
                draw_sprite(s50_Arrow, (2 * LEFT) + flicker20, TRANS_LEFT + 48, windowTop + 8);
                draw_sprite(s50_Arrow, (2 * RIGHT) + flicker20, TRANS_LEFT + 88, windowTop + 8);
            }
            
            var yPos = windowTop + 24;
            
            for (var i = 0; i < NUM_UNITS; i++)
            {
                if ((fromLoc.units[i] + movingUnits[i]) > 0)
                {
                    var valFrom = fromLoc.units[i] - movingUnits[i];
                    var strFrom = UNIT_ICONS[i] + string(valFrom);
                    draw_text(TRANS_LEFT + 16, yPos + 16, strFrom);
                    var valTo = movingUnits[i];
                    var strTo = UNIT_ICONS[i] + string(valTo);
                    draw_text(TRANS_LEFT + 104, yPos + 16, strTo);
                    
                    if (valTo == 0)
                        draw_sprite(s50_Units, i, (TRANS_LEFT + 56) - 8, yPos);
                    else if (valFrom == 0)
                        draw_sprite(s50_Units, i, TRANS_LEFT + 56 + 8, yPos);
                    else
                        draw_sprite(s50_Units, i, TRANS_LEFT + 56, yPos);
                    
                    if (transY == i)
                    {
                        if (valTo != 0)
                            draw_sprite(s50_Arrow, (2 * LEFT) + flicker20, TRANS_LEFT + 48, yPos + 16);
                        
                        if (valFrom != 0)
                            draw_sprite(s50_Arrow, (2 * RIGHT) + flicker20, TRANS_LEFT + 88, yPos + 16);
                    }
                    
                    yPos += 32;
                }
            }
        }
    }
    
    if (state == STATE_END_BATTLE)
    {
        draw_sprite(s50_BattleOverWindow, 0, GRID_LEFT, GRID_TOP + 64);
        scrSetFont(global.fontTall);
        
        if (winner == 1)
            draw_set_color(global.palette[9]);
        
        if (winner == 2)
            draw_set_color(global.palette[4]);
        
        draw_text_centered(192, GRID_TOP + 72, endMsg, 8);
        scrSetFont(global.fontAvianos);
        draw_set_color(c_white);
        draw_text_ext(GRID_LEFT + 16, GRID_TOP + 96, endSubMsg, 8, 160);
    }
}

if (state == STATE_COMBAT && subState >= 2)
{
    var totalExtras = 0;
    
    for (var i = 0; i < NUM_UNITS; i++)
        totalExtras += extraUnits[1][i];
    
    if (totalExtras > 0)
    {
        draw_set_color(c_white);
        scrStringDrawVal(viewx, viewy, "extra", totalExtras);
    }
    
    totalExtras = 0;
    
    for (var i = 0; i < NUM_UNITS; i++)
        totalExtras += extraUnits[2][i];
    
    if (totalExtras > 0)
    {
        draw_set_color(c_white);
        scrStringDrawVal((viewx + 384) - 80, viewy, "extra", totalExtras);
    }
    
    draw_set_color(c_black);
    draw_rectangle(viewx, viewy + 192, viewx + 384, viewy + 216, false);
    
    if (!global.attractMode)
    {
        if (defendPlayer == 1 && surpriseAttack)
        {
            draw_set_color(c_white);
            scrStringDrawCenterAltExt(viewx + 96, viewy + 200, "surprised", "*", 16, 4);
        }
        else
        {
            for (var i = 0; i < 4; i++)
            {
                var retreatAvail = true;
                
                if (defendPlayer == 1 && retreatLoc == -4)
                    retreatAvail = false;
                
                if (!retreatAvail && (i + 1) == ORDER_FLEE)
                    continue;
                
                if (orderSel[1] == (i + 1))
                {
                    draw_set_color(global.palette[17]);
                    draw_rectangle(viewx + (48 * i), viewy + 192, viewx + (48 * i) + 47, viewy + 216, false);
                }
                
                if (currOrder[1] == (i + 1))
                    draw_set_color(global.palette[9]);
                else
                    draw_set_color(c_white);
                
                var orderStr;
                
                if ((i + 1) == ORDER_ATTACK)
                    orderStr = scrStringExt("attack", "*", 4, 0);
                
                if ((i + 1) == ORDER_HOLD)
                    orderStr = scrStringExt("hold", "*", 4, 0);
                
                if ((i + 1) == ORDER_RAZE)
                    orderStr = scrStringExt("raze", "*", 4, 0);
                
                if ((i + 1) == ORDER_FLEE)
                    orderStr = scrStringExt("flee", "*", 4, 0);
                
                if (orderSel[1] == (i + 1))
                {
                    if ((floor(orderFlicker[1] / 8) % 2) == 0)
                        draw_text(viewx + (48 * i) + 8, viewy + 200, orderStr);
                }
                else
                {
                    draw_text(viewx + (48 * i) + 8, viewy + 200, orderStr);
                }
            }
        }
        
        if (numPlayers == 2)
        {
            if (defendPlayer == 2 && surpriseAttack)
            {
                draw_set_color(c_white);
                scrStringDrawCenterAltExt(viewx + 192 + 96, viewy + 200, "surprised", "*", 16, 4);
            }
            else
            {
                for (var i = 4; i < 8; i++)
                {
                    var retreatAvail = true;
                    
                    if (defendPlayer == 2 && retreatLoc == -4)
                        retreatAvail = false;
                    
                    if (!retreatAvail && (i - 3) == ORDER_FLEE)
                        continue;
                    
                    if (orderSel[2] == (i - 3))
                    {
                        draw_set_color(global.palette[13]);
                        draw_rectangle(viewx + (48 * i), viewy + 192, viewx + (48 * i) + 47, viewy + 216, false);
                    }
                    
                    if (currOrder[2] == (i - 3))
                        draw_set_color(global.palette[4]);
                    else
                        draw_set_color(c_white);
                    
                    var orderStr;
                    
                    if ((i - 3) == ORDER_ATTACK)
                        orderStr = scrStringExt("attack", "*", 4, 0);
                    
                    if ((i - 3) == ORDER_HOLD)
                        orderStr = scrStringExt("hold", "*", 4, 0);
                    
                    if ((i - 3) == ORDER_RAZE)
                        orderStr = scrStringExt("raze", "*", 4, 0);
                    
                    if ((i - 3) == ORDER_FLEE)
                        orderStr = scrStringExt("flee", "*", 4, 0);
                    
                    if (orderSel[2] == (i - 3))
                    {
                        if ((floor(orderFlicker[2] / 8) % 2) == 0)
                            draw_text(viewx + (48 * i) + 8, viewy + 200, orderStr);
                    }
                    else
                    {
                        draw_text(viewx + (48 * i) + 8, viewy + 200, orderStr);
                    }
                }
            }
            
            draw_set_color(c_white);
            draw_line(viewx + 192, viewy + 192, viewx + 192, viewy + 216);
        }
    }
    else if (!global.attractModeLibrary)
    {
        draw_set_color(c_white);
        scrStringDrawCenterAltExt(viewx + 192, viewy + 200, "demo", "*", 42, 4);
    }
    
    with (o50__Unit)
    {
        if (orders != ORDER_NONE)
        {
            if (team == 1 && (floor(other.orderFlicker[1] / 8) % 2) == 1)
                draw_sprite(s50_OrderGiven, 0, x, y - 16);
            
            if (team == 2 && (floor(other.orderFlicker[2] / 8) % 2) == 1)
                draw_sprite(s50_OrderGiven, 0, x, y - 16);
        }
    }
}

if (!fogOfWar && !custom)
{
    if (controller == 3)
    {
        for (var i = 0; i < ds_list_size(potMoves); i++)
        {
            var item = ds_list_find_value(potMoves, i);
            
            if (aiToX == item.toX && aiToY == item.toY && aiFromX == item.fromX && aiFromY == item.fromY)
                draw_set_color(c_red);
            else if (aiToXalt == item.toX && aiToYalt == item.toY)
                draw_set_color(c_blue);
            else
                draw_set_color(c_white);
            
            draw_text(0, i * 8, string(item.fromX) + " / " + string(item.fromY) + " > " + string(item.toX) + " / " + string(item.toY) + ": " + string(item.val));
        }
    }
}

if (state == STATE_GOD_SELECT)
{
    if (controller == 3 && !fogOfWar && !custom)
    {
        draw_set_color(c_red);
        draw_text(0, 0, string(godValue[god]));
        
        for (var i = 0; i < NUM_GODS; i++)
            draw_text(72, 8 * i, string(godValue[i]));
    }
}
