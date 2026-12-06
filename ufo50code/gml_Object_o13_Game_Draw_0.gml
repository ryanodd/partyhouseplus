var viewx = camera_get_view_x(view_get_camera(0));
var viewy = camera_get_view_y(view_get_camera(0));
var centerX = viewx + 192;

if (state == STATE_INTRO)
{
    if (cutIndex == 0)
    {
        scrFillScreen(0);
        draw_sprite(s13_IntroMine, 0, 0, 0);
    }
    
    if (cutIndex >= 1)
        draw_sprite(s13_IntroFire, floor(timer / 5) % 3, 176, 128);
    
    if (cutIndex >= 2)
        draw_sprite(s13_IntroDodger, 0, 180, 112);
    
    if (cutIndex >= 4)
        draw_sprite(s13_Brand, 0, 168, 136);
    
    if (cutIndex >= 6)
    {
        draw_sprite(s13_IntroHorse, 0, 256, 96);
        draw_sprite(s13_Maria, 10, 304, 136);
    }
    
    if (cutIndex >= 8)
        draw_sprite(s13_IntroGran, 0, 88, 120);
    
    if (cutIndex >= 12)
        scrFillScreen(0);
    
    draw_set_color(c_white);
    scrSetFont(global.fontGrimstone);
    var str = scrMessageWrite(2);
    
    if (cutIndex < 12)
    {
        draw_text_ext(48, 168, str, 16, 288);
    }
    else
    {
        str = string_even(str, 3);
        draw_text_centered(192, 96, str, 8);
    }
    
    if (skipCount > 65)
        draw_sprite(sDCutSkip, 3, (camera_get_view_x(view_get_camera(0)) + 384) - 32, (camera_get_view_y(view_get_camera(0)) + 216) - 8);
    else if (skipCount > 45)
        draw_sprite(sDCutSkip, 2, (camera_get_view_x(view_get_camera(0)) + 384) - 32, (camera_get_view_y(view_get_camera(0)) + 216) - 8);
    else if (skipCount > 25)
        draw_sprite(sDCutSkip, 1, (camera_get_view_x(view_get_camera(0)) + 384) - 32, (camera_get_view_y(view_get_camera(0)) + 216) - 8);
    else if (skipCount > 15)
        draw_sprite(sDCutSkip, 0, (camera_get_view_x(view_get_camera(0)) + 384) - 32, (camera_get_view_y(view_get_camera(0)) + 216) - 8);
}

if (state == STATE_ENDING)
{
    if (cutIndex < 8)
        scrFillScreen(0);
    
    if (cutIndex <= 2)
    {
        draw_sprite(s13_Dodger, 0, 136, viewy + 128 + 16);
        draw_sprite(s13_Brand, 0, 152, viewy + 128 + 16);
        draw_sprite(s13_MoneyBag, 0, 168, viewy + 120 + 16);
        draw_sprite(s13_MoneyBag, 0, 176, viewy + 104 + 16);
    }
    
    if (cutIndex <= 4)
    {
        draw_sprite(s13_MoneyBag, 0, 184, viewy + 120 + 16);
        draw_sprite_ext(s13_Maria, 0, 216, viewy + 128 + 16, -1, 1, 0, c_white, 1);
        draw_sprite(s13_IntroHorse, 0, 224, viewy + 88 + 16);
    }
    
    draw_set_color(c_white);
    scrSetFont(global.fontGrimstone);
    var str = scrMessageWrite(2);
    draw_text_ext(48, viewy + 168, str, 16, 304);
    
    if (subState == 5)
    {
        scrSetFont(global.fontBigWestern);
        var _alphaVal = scrQuantize(stateTimer, 20);
        _alphaVal /= 120;
        draw_set_alpha(_alphaVal);
        draw_text_centered(viewx + 192, viewy + 32, scrStringEven("the_end", 3), 16);
        draw_set_alpha(1);
        
        if (stateTimer >= 160)
        {
            draw_set_color(c_white);
            scrSetFont(global.fontGrimstone);
            draw_text_ce(viewx + 192, viewy + 72, scrStringVal("ending_stars", endingStars, NUM_LEVELS * 3), 4);
            
            if ((floor(stateTimer / 12) % 2) == 0 || stateTimer >= 280)
            {
                var _rank;
                
                if (endingStars == 60)
                    _rank = scrString("rank_4");
                else if (endingStars >= 50)
                    _rank = scrString("rank_3");
                else if (endingStars >= 40)
                    _rank = scrString("rank_2");
                else
                    _rank = scrString("rank_1");
                
                draw_text_ce(viewx + 192, viewy + 88, "'" + _rank + "'", 4);
            }
        }
    }
}

if (state == STATE_CLIMAX)
{
    scrFillScreen(0);
    
    if (cutIndex >= 2 && subState != 4)
        draw_sprite(s13_IntroMine, 1, 0, 0);
    else
        draw_sprite(s13_IntroMine, 0, 0, 0);
    
    draw_set_color(c_white);
    scrSetFont(global.fontGrimstone);
    var str = scrMessageWrite(2);
    
    if (cutIndex < 12)
    {
        draw_text_ext(48, 168, str, 16, 288);
    }
    else
    {
        str = string_even(str, 3);
        draw_text_centered(192, 96, str, 8);
    }
}

if (state == STATE_LEVEL_SELECT)
{
    scrFillScreen(0);
    
    for (var i = selX; i <= min(selX + 2, NUM_LEVELS); i++)
    {
        var drawLevel = levels[i];
        
        if (instance_exists(drawLevel))
        {
            var leftX = 384 * (i - 1);
            var midX = leftX + 192;
            draw_sprite(s13_MissionBrief, 0, leftX, viewy);
            
            if (subState == 3)
            {
                if (!newStar && levelsStarred[i])
                    draw_sprite(s13_MissionBrief, 1, leftX, viewy);
            }
            else if (subState == 4)
            {
                if ((floor(stateTimer / 8) % 2) == 0)
                    draw_sprite(s13_MissionBrief, 1, leftX, viewy);
            }
            else if (levelsStarred[i])
            {
                draw_sprite(s13_MissionBrief, 1, leftX, viewy);
            }
            
            draw_set_color(c_white);
            scrSetFont(global.fontBigWestern);
            draw_text_centered(midX, 8, drawLevel.missionName, 16);
            draw_set_color(c_white);
            scrSetFont(global.fontGrimstone);
            strLines = drawLevel.missionText;
            
            for (var j = 0; j < 6; j++)
                draw_text_centered(midX, 72 + (j * 16), string_even(strLines[j], 1), 8);
            
            draw_set_color(global.palette[2]);
            scrSetFont(global.fontGrimstone);
            
            if (i == highestLevel)
                scrDrawTextInput(midX, 176, drawLevel.missionTip, 0, 0, 1);
            else if (!levelsStarred[i])
                draw_text_ce(midX, 176, scrStringVal("earns_star", drawLevel.starGoal), 2);
            
            draw_set_color(c_black);
            scrSetFont(global.fontFancyShort);
            
            if (i == highestLevel)
            {
                var str = "*** " + scrString("not_completed") + " ***";
                draw_text_centered(midX, 192, str, 8);
            }
            else if (subState == 5)
            {
                if (angelAward)
                {
                    if (lvl != 19)
                        draw_text_centered(midX, 192, scrStringExt("no_casualties", "*", 32, 4), 8);
                    else
                        draw_text_centered(midX, 192, scrStringExt("no_extra_casualties", "*", 32, 4), 8);
                }
                
                if (devilAward)
                    draw_text_centered(midX, 192, scrStringExt("max_casualties", "*", 32, 4), 8);
            }
            else
            {
                var str = "*** " + string_even(scrStringVal("best_time", max(0, bestTimes[i])), 3) + " ***";
                
                if (subState == 3)
                {
                    if ((floor(stateTimer / 8) % 2) == 0)
                        draw_text_centered(midX, 192, str, 8);
                }
                else
                {
                    draw_text_centered(midX, 192, str, 8);
                }
            }
            
            if (subState == 3 || subState == 4)
            {
                if (!angelAward && levelsAngel[i])
                    draw_sprite(s13_MissionBrief, 5, leftX, 0);
                
                if (!devilAward && levelsDevil[i])
                    draw_sprite(s13_MissionBrief, 6, leftX, 0);
            }
            else if (subState == 5)
            {
                if (angelAward)
                {
                    if ((floor(stateTimer / 8) % 2) == 0)
                        draw_sprite(s13_MissionBrief, 5, leftX, 0);
                }
                else if (levelsAngel[i])
                {
                    draw_sprite(s13_MissionBrief, 5, leftX, 0);
                }
                
                if (devilAward)
                {
                    if ((floor(stateTimer / 8) % 2) == 0)
                        draw_sprite(s13_MissionBrief, 6, leftX, 0);
                }
                else if (levelsDevil[i])
                {
                    draw_sprite(s13_MissionBrief, 6, leftX, 0);
                }
            }
            else
            {
                if (levelsAngel[i])
                    draw_sprite(s13_MissionBrief, 5, leftX, 0);
                
                if (levelsDevil[i])
                    draw_sprite(s13_MissionBrief, 6, leftX, 0);
            }
            
            if (i == (selX + 1) && scr13_CameraDone())
            {
                var maxX = min(highestLevel, NUM_LEVELS);
                
                if (i > 1)
                    draw_sprite(s13_MissionBrief, 3, leftX + 24, viewy);
                
                if (i < maxX)
                {
                    if (subState == 6)
                    {
                        if ((floor(stateTimer / 8) % 2) == 0)
                            draw_sprite(s13_MissionBrief, 2, leftX + 336, viewy);
                    }
                    else if (subState <= 2)
                    {
                        draw_sprite(s13_MissionBrief, 2, leftX + 336, viewy);
                    }
                }
            }
        }
    }
}

if (state == STATE_2P_RULES)
{
    var midX = 192;
    draw_sprite(s13_MissionBrief, 0, 0, 0);
    draw_set_color(c_white);
    scrSetFont(global.fontBigWestern);
    draw_text_centered(midX, 8, scrStringExt("the_rules", "*", 32, 4), 16);
    scrSetFont(global.fontGrimstone);
    draw_set_color(global.palette[9]);
    scrStringDrawExt(80, 72, "rules_content_1", "*", 12, 0);
    draw_set_color(c_white);
    scrStringDrawExt(176, 72, "rules_content_2", "*", 11, 0);
    draw_text(272, 72, "10");
    draw_sprite(s13_Coin, 0, 288, 72);
    draw_text(144, 96, "( 1");
    draw_sprite(s13_MoneyBag, 0, 168, 92);
    draw_text(192, 96, "= 4");
    draw_sprite(s13_Coin, 0, 216, 96);
    draw_text(232, 96, ")");
    scrSetFont(global.fontGrimstone);
    draw_set_color(global.palette[19]);
    scrStringDrawExt(80, 128, "rules_content_3", "*", 12, 0);
    draw_set_color(c_white);
    scrStringDrawExt(176, 128, "rules_content_4", "*", 16, 0);
    draw_text(80, 144, scrStringVal("rules_content_5", TURN_COUNT_2P));
    draw_set_color(c_black);
    scrSetFont(global.fontFancyShort);
    var str = scrStringVal("2p_win_record", wins[1], wins[2]);
    draw_text_ce(midX, 192, str, 2);
}

if (state == STATE_LEVEL_GEN && subState != 0)
{
    if (numPlayers == 1)
    {
        scrSetFont(global.fontBigWestern);
        draw_set_color(c_white);
        draw_text_centered(centerX, viewy + 96, string_even(currLevel.missionName, 3), 16);
    }
    
    if (numPlayers == 2)
    {
        scrSetFont(global.fontBigWestern);
        draw_set_color(c_white);
        draw_text_centered(centerX, viewy + 96, scrStringExt("get_ready", lvl, 32, 4), 16);
    }
}

if (state == STATE_TURN_READY)
{
    if (scr13_CameraDone())
    {
        draw_set_color(c_white);
        scrSetFont(global.fontBigWestern);
        
        if (verify(activeChar))
        {
            if (flicker16)
            {
                if (numPlayers == 1)
                {
                    draw_sprite_ext(s13_Pointer, 0, activeChar.x, activeChar.y - 64, 1, 1, 0, c_white, 1);
                }
                else
                {
                    var _player = player;
                    
                    if (switchSides && _player == 1)
                        _player = 2;
                    else if (switchSides && _player == 2)
                        _player = 1;
                    
                    if (global.language == global.LANG_JAPANESE)
                        draw_sprite_ext(s13_Pointer, _player + 2, activeChar.x, activeChar.y - 64, 1, 1, 0, c_white, 1);
                    else
                        draw_sprite_ext(s13_Pointer, _player, activeChar.x, activeChar.y - 64, 1, 1, 0, c_white, 1);
                }
            }
        }
    }
}

if (state == STATE_TURN_GO)
{
    if (turnTimerActive)
    {
        draw_set_color(c_white);
        scrSetFont(global.fontBigWestern);
        var seconds = max(ceil(turnTimer / 60), 1);
        
        if (seconds < 10)
            draw_text((viewx + 384) - 16, viewy, string(seconds));
        else
            draw_text((viewx + 384) - 32, viewy, string(seconds));
    }
    
    if (lvl == 4)
    {
        draw_set_halign(fa_left);
        scrSetFont(global.fontGrimstone);
        draw_text_bg(1776, 256, scrStringManual("game_meta_message_13_1", 0), 0, 8, 8, false);
        draw_text_bg(1776, 264, scrStringManual("game_meta_message_13_2", 0), 0, 8, 8, false);
        draw_text_bg(1776, 272, scrStringManual("game_meta_message_13_3", 0), 0, 8, 8, false);
    }
}

if (state == STATE_TURN_END)
{
    if (player <= numPlayers && subState >= 1 && subState <= 2)
    {
        draw_set_color(global.palette[9]);
        scrSetFont(global.fontBigWestern);
        
        if (verify(activeChar))
        {
            if (timePassed < TURN_PASS_TIME)
                draw_text_centered(viewx + 192, viewy + 8, scrStringExt("time_up", "*", 32, 4), 16);
            else
                draw_text_centered(centerX, viewy + 8, scrStringExt("passed_turn", "*", 32, 4), 16);
        }
        else
        {
            draw_text_centered(centerX, viewy + 8, scrStringExt("turn_ended", "*", 32, 4), 16);
        }
    }
}

if (state == STATE_TURN_GO || state == STATE_TURN_READY || state == STATE_MATCH_OVER || state == STATE_AI_TURN_GO || (state == STATE_TURN_END && player <= numPlayers))
{
    if (messageTimer && !messageAlt)
    {
        messageTimer--;
        draw_set_color(c_white);
        scrSetFont(global.fontGrimstone);
        
        if ((floor(messageTimer / 8) % 2) == 1)
            scrStringDrawCenterAltExt(viewx + 192, viewy + 64, messageContent, "*", 32, 4);
    }
    else if (messageTimer && messageAlt)
    {
        messageTimer--;
        draw_set_color(c_white);
        scrSetFont(global.fontGrimstone);
        
        if ((floor(messageTimer / 8) % 2) == 1)
            scrStringDrawCenterAltExt(messageX, messageY, messageContent, "*", 32, 4);
    }
    
    if (numPlayers == 1 && state != STATE_AI_TURN_GO)
    {
        var row = 0;
        draw_set_color(c_black);
        
        if (currLevel.moneyGoal > 0)
        {
            if (lvl != NUM_LEVELS)
                draw_rectangle(viewx, viewy, viewx + 39, viewy + 23, false);
            else
                draw_rectangle(viewx, viewy, viewx + 39, viewy + 31, false);
        }
        else
        {
            draw_rectangle(viewx, viewy, viewx + 39, viewy + 15, false);
        }
        
        if (verify(currLevel))
        {
            if (currLevel.moneyGoal > 0)
            {
                draw_sprite(s13_HUDIcons, 3, viewx, viewy + (row * 8));
                
                if (stolenMoney > currLevel.moneyGoal)
                    stolenMoney = currLevel.moneyGoal;
                
                var i;
                
                for (i = 0; i < currLevel.moneyGoal; i++)
                {
                    if (i < 8)
                        draw_sprite(s13_HUDIcons, 0, viewx + (i * 4) + 8, viewy + (row * 8));
                    else
                        draw_sprite(s13_HUDIcons, 0, viewx + ((i - 8) * 4) + 8, viewy + (row * 8) + 8);
                }
                
                for (i = 0; i < floor(stolenMoney); i++)
                {
                    if (i < 8)
                        draw_sprite(s13_HUDIcons, 2, viewx + (i * 4) + 8, viewy + (row * 8));
                    else
                        draw_sprite(s13_HUDIcons, 2, viewx + ((i - 8) * 4) + 8, viewy + (row * 8) + 8);
                }
                
                if (floor(stolenMoney) != stolenMoney)
                {
                    if (i < 8)
                        draw_sprite(s13_HUDIcons, 1, viewx + (i * 4) + 8, viewy + (row * 8));
                    else
                        draw_sprite(s13_HUDIcons, 1, viewx + ((i - 8) * 4) + 8, viewy + (row * 8) + 8);
                }
                
                if (currLevel.moneyGoal > 8)
                {
                    draw_set_color(c_black);
                    draw_rectangle(viewx, viewy + 16, viewx + 39, viewy + 23, false);
                    row++;
                }
                
                row++;
            }
            else if (currLevel.killMission == KILL_ALL)
            {
                draw_sprite(s13_HUDIcons, 6, viewx, viewy + (row * 8));
                
                for (var i = 0; i < totalOfficers; i++)
                {
                    if (i < 8)
                        draw_sprite(s13_HUDIcons, 4, viewx + (i * 4) + 8, viewy + (row * 8));
                    else
                        draw_sprite(s13_HUDIcons, 4, viewx + ((i - 8) * 4) + 8, viewy + (row * 8) + 8);
                }
                
                for (var i = 0; i < (totalOfficers - instance_number(o13_Officer)); i++)
                {
                    if (i < 8)
                        draw_sprite(s13_HUDIcons, 5, viewx + (i * 4) + 8, viewy + (row * 8));
                    else
                        draw_sprite(s13_HUDIcons, 5, viewx + ((i - 8) * 4) + 8, viewy + (row * 8) + 8);
                }
                
                if (totalOfficers > 8)
                {
                    draw_set_color(c_black);
                    draw_rectangle(viewx, viewy + 16, viewx + 39, viewy + 23, false);
                    row++;
                }
                
                row++;
            }
            
            draw_sprite(s13_AmmoHUD, bulletSupply[1], viewx, viewy + (row * 8));
            row++;
            draw_set_color(c_white);
            scrSetFont(global.fontDefault);
            var displayTime = currLevel.timeLimit - floor(matchTimer / 60);
            var extraZeroes;
            
            if (displayTime > 9999)
                extraZeroes = 0;
            else if (displayTime > 999)
                extraZeroes = 1;
            else if (displayTime > 99)
                extraZeroes = 2;
            else if (displayTime > 9)
                extraZeroes = 3;
            else
                extraZeroes = 4;
            
            for (var i = 0; i < extraZeroes; i++)
                draw_text(viewx + (8 * i), viewy + (row * 8), "0");
            
            draw_set_halign(fa_right);
            draw_text(viewx + 40, viewy + (row * 8), string(displayTime));
            draw_set_halign(fa_left);
            row++;
        }
    }
    
    if (numPlayers == 2)
    {
        if (verify(currLevel))
        {
            draw_set_color(c_black);
            draw_rectangle(viewx, viewy, viewx + 47, viewy + 15, false);
            
            if (player == 1)
                draw_sprite(s13_MoneyHUD2P, min(stolenMoney, currLevel.moneyGoal), viewx, viewy);
            
            if (player == 2)
                draw_sprite(s13_TimeHUD2P, turnCounter, viewx, viewy);
            
            draw_sprite(s13_AmmoHUD2P, bulletSupply[player], viewx, viewy + 8);
            var drawX = viewx;
            
            with (activeChar)
            {
                if (powerUps[PU_EXPLODE])
                {
                    draw_sprite(s13_ItemIcons, 0, drawX, viewy + 16);
                    drawX += 8;
                }
                
                if (powerUps[PU_PUNCH])
                {
                    draw_sprite(s13_ItemIcons, 1, drawX, viewy + 16);
                    drawX += 8;
                }
                
                if (powerUps[PU_DRAW])
                {
                    draw_sprite(s13_ItemIcons, 2, drawX, viewy + 16);
                    drawX += 8;
                }
            }
        }
    }
}

if (state == STATE_MATCH_OVER)
{
    if (numPlayers == 1)
    {
        draw_set_color(c_white);
        scrSetFont(global.fontBigWestern);
        
        if (winner == 1)
            draw_text_centered(centerX, viewy + 32, scrStringExt("you_have_won", "*", 32, 4), 16);
        
        if (winner == 2)
            draw_text_centered(centerX, viewy + 32, scrStringExt("game_over", "*", 32, 4), 16);
        
        scrSetFont(global.fontGrimstone);
        
        if (endCondition == END_P1_DEAD)
            scrStringDrawCenterAltExt(centerX, viewy + 72, "outlaws_perished", "*", 40, 4);
        
        if (endCondition == END_MONEY_STOLEN)
            scrStringDrawCenterAltExt(centerX, viewy + 72, "stole_money", "*", 40, 4);
        
        if (endCondition == END_TIME_OUT)
            scrStringDrawCenterAltExt(centerX, viewy + 72, "out_of_time", "*", 40, 4);
        
        if (endCondition == END_KILL_ALL)
            scrStringDrawCenterAltExt(centerX, viewy + 72, "wiped_out_lawmen", "*", 40, 4);
        
        if (endCondition == END_KILL_SWITCH || endCondition == END_KILL_AMMO)
            scrStringDrawCenterAltExt(centerX, viewy + 72, "mission_success", "*", 40, 4);
        
        if (endCondition == END_LOST_MONEY)
            scrStringDrawCenterAltExt(centerX, viewy + 72, "lost_money", "*", 40, 4);
        
        if (endCondition == END_CASUALTY)
            scrStringDrawCenterAltExt(centerX, viewy + 72, "caused_casualty", "*", 40, 4);
        
        if (endCondition == END_KILLED_SHERIFF)
            scrStringDrawCenterAltExt(centerX, viewy + 72, "killed_sheriff", "*", 40, 4);
        
        if (endCondition == END_LEFT_WITHOUT_MONEY)
            scrStringDrawCenterAltExt(centerX, viewy + 72, "left_without_money", "*", 40, 4);
        
        if (endCondition == END_NOT_ENOUGH_AMMO)
            scrStringDrawCenterAltExt(centerX, viewy + 72, "not_enough_ammo", "*", 40, 4);
    }
    
    if (numPlayers == 2 && subState > 1)
    {
        draw_set_color(c_white);
        
        if (winner == 1)
            draw_set_color(global.palette[9]);
        
        if (winner == 2)
            draw_set_color(global.palette[19]);
        
        scrSetFont(global.fontBigWestern);
        
        if (winner == 1)
            draw_text_centered(centerX, viewy + 32, scrStringExt("outlaws_won", "*", 32, 4), 16);
        else if (winner == 2)
            draw_text_centered(centerX, viewy + 32, scrStringExt("lawmen_won", "*", 32, 4), 16);
        else if (winner == 3)
            draw_text_centered(centerX, viewy + 32, scrStringExt("draw", "*", 32, 4), 16);
        
        draw_set_color(c_white);
        scrSetFont(global.fontGrimstone);
        
        if (endCondition == END_P1_ALL_DEAD)
            scrStringDrawCenterAltExt(centerX, viewy + 72, "all_outlaws_perished", "*", 40, 4);
        
        if (endCondition == END_P2_DEAD)
            scrStringDrawCenterAltExt(centerX, viewy + 72, "lawmen_perished", "*", 40, 4);
        
        if (endCondition == END_MONEY_STOLEN)
            scrStringDrawCenterAltExt(centerX, viewy + 72, "outlaws_stole", "*", 40, 4);
        
        if (endCondition == END_TIME_OUT)
            scrStringDrawCenterAltExt(centerX, viewy + 72, "outlaws_out_of_time", "*", 40, 4);
        
        if (endCondition == END_LOST_MONEY)
            scrStringDrawCenterAltExt(centerX, viewy + 72, "lost_money_2p", "*", 40, 4);
        
        draw_sprite(s13_MissionBrief, 4, viewx, viewy);
        draw_set_color(c_black);
        scrSetFont(global.fontFancyShort);
        var str = scrString("p1") + ": " + string(wins[1]) + "     " + scrString("p2") + ": " + string(wins[2]);
        draw_text_ce(centerX, viewy + 192, str, 2);
    }
    
    if (subState == 2)
    {
        draw_set_color(c_white);
        scrSetFont(global.fontGrimstone);
        
        if (numPlayers == 1)
        {
            if (winner == 1)
            {
                draw_set_color(global.palette[8]);
                draw_text_ce(centerX, viewy + 96, scrStringVal("seconds_left", floor(matchTimer / 60)), 4);
                draw_set_color(c_white);
            }
            
            if (!newRecord && !angelAward && !devilAward)
            {
                if (winner != 1)
                {
                    if (selY == 0)
                        draw_set_color(global.palette[3]);
                    else
                        draw_set_color(global.palette[16]);
                    
                    scrStringDrawCenterAltExt(centerX, viewy + 120, "try_again", "*", 32, 4);
                    
                    if (selY == 1)
                        draw_set_color(global.palette[3]);
                    else
                        draw_set_color(global.palette[16]);
                    
                    scrStringDrawCenterAltExt(centerX, viewy + 136, "quit", "*", 32, 4);
                }
                else
                {
                    if (selY == 0)
                        draw_set_color(global.palette[3]);
                    else
                        draw_set_color(global.palette[16]);
                    
                    scrStringDrawCenterAltExt(centerX, viewy + 120, "play_again", "*", 32, 4);
                    
                    if (selY == 1)
                        draw_set_color(global.palette[3]);
                    else
                        draw_set_color(global.palette[16]);
                    
                    if (lvl >= NUM_LEVELS)
                        scrStringDrawCE(centerX, viewy + 136, "goto_ending", 4);
                    else
                        scrStringDrawCenterAltExt(centerX, viewy + 136, "change_level", "*", 32, 4);
                }
            }
            else
            {
                draw_set_color(global.palette[3]);
                
                if (flicker16)
                {
                    if (newRecord)
                        scrStringDrawCenterAltExt(centerX, viewy + 112, "new_record", "*", 32, 4);
                    
                    if (angelAward)
                    {
                        if (lvl != 19)
                            scrStringDrawCenterAltExt(centerX, viewy + 128, "no_casualties", "*", 32, 4);
                        else
                            scrStringDrawCenterAltExt(centerX, viewy + 128, "no_extra_casualties", "*", 32, 4);
                    }
                    
                    if (devilAward)
                        scrStringDrawCenterAltExt(centerX, viewy + 128, "max_casualties", "*", 32, 4);
                }
            }
        }
        else
        {
            if (selY == 0)
                draw_set_color(global.palette[3]);
            else
                draw_set_color(global.palette[16]);
            
            scrStringDrawCenterAltExt(centerX, viewy + 128, "rematch", "*", 32, 4);
            
            if (selY == 1)
                draw_set_color(global.palette[3]);
            else
                draw_set_color(global.palette[16]);
            
            scrStringDrawCE(centerX, viewy + 144, "swap_sides", 4);
        }
    }
}
