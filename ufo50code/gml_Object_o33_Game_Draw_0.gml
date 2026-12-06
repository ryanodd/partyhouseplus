scrSetFont(fontDefault);
draw_set_color(c_white);
var viewx = camera_get_view_x(view_get_camera(0));
var viewy = camera_get_view_y(view_get_camera(0));

if (state == STATE_MODE_SELECT)
{
    scrFillScreen(0);
    
    if (subState <= 2)
    {
        scrFillScreen(global.palette[25]);
        scrSetFont(fontFancyBold);
        scrStringDrawCenterAltExt(192, 80, "mode_select", "*", 24, 4);
        scrSetFont(fontFancy);
        
        if (titleY == 0)
            draw_set_color(global.palette[10]);
        else
            draw_set_color(global.palette[16]);
        
        scrStringDrawCenterAltExt(192, 96, "story", "*", 24, 4);
        
        if (titleY == 1)
            draw_set_color(global.palette[10]);
        else
            draw_set_color(global.palette[16]);
        
        scrStringDrawCenterAltExt(192, 104, "quick_match", "*", 24, 4);
        
        if (highestLevel > NUM_LEVELS)
        {
            if (titleY == 2)
                draw_set_color(global.palette[10]);
            else
                draw_set_color(global.palette[16]);
            
            scrStringDrawCenterAltExt(192, 112, "streak", "*", 24, 4);
            
            if (titleY == 2)
            {
                draw_sprite(s33_StreakWindow, 0, 72, 168);
                draw_set_color(c_white);
                scrStringDrawVal(80, 176, "current", currStreak);
                scrStringDrawVal(192, 176, "best", bestStreak);
            }
        }
    }
    else if (subState <= 4)
    {
        scrFillScreen(global.palette[29]);
        scrSetFont(fontFancyBold);
        scrStringDrawCenterAltExt(192, 80, "match_style", "*", 24, 4);
        scrSetFont(fontFancy);
        
        if (titleY == 0)
            draw_set_color(global.palette[10]);
        else
            draw_set_color(global.palette[16]);
        
        scrStringDrawCenterAltExt(192, 96, "campaign", "*", 24, 4);
        
        if (titleY == 1)
            draw_set_color(global.palette[10]);
        else
            draw_set_color(global.palette[16]);
        
        scrStringDrawCenterAltExt(192, 104, "skirmish", "*", 24, 4);
    }
    else if (subState <= 6)
    {
        scrFillScreen(global.palette[29]);
        var yStart = (216 - ((NUM_LEVELS * 8) + 24)) / 2;
        yStart = 8 * floor(yStart / 8);
        scrSetFont(fontFancyBold);
        scrStringDrawCenterAltExt(192, yStart, "scenario_select", "*", 24, 4);
        scrSetFont(fontFancy);
        
        for (var i = 0; i < NUM_LEVELS; i++)
        {
            if (i >= highestLevel)
                draw_set_color(global.palette[29]);
            else if (titleY == i)
                draw_set_color(global.palette[10]);
            else
                draw_set_color(global.palette[16]);
            
            if (i < 9)
                draw_text_bg(128, yStart + 24 + (8 * i), string(i + 1) + ". ", 0, 8, 8, false);
            else
                draw_text_bg(128, yStart + 24 + (8 * i), string(i + 1) + ".", 0, 8, 8, false);
            
            scrStringDrawExt(160, yStart + 24 + (8 * i), "scenario_" + string(i + 1), "*", 12, 4);
        }
    }
    else if (subState <= 8)
    {
        scrFillScreen(global.palette[30]);
        scrSetFont(fontFancyBold);
        scrStringDrawCenterAltExt(192, 80, "difficulty_select", "*", 24, 4);
        scrSetFont(fontFancy);
        
        if (titleY == 0)
            draw_set_color(global.palette[10]);
        else
            draw_set_color(global.palette[16]);
        
        scrStringDrawCenterAltExt(192, 96, "easy", "*", 24, 4);
        
        if (titleY == 1)
            draw_set_color(global.palette[10]);
        else
            draw_set_color(global.palette[16]);
        
        scrStringDrawCenterAltExt(192, 104, "medium", "*", 24, 4);
        
        if (titleY == 2)
            draw_set_color(global.palette[10]);
        else
            draw_set_color(global.palette[16]);
        
        scrStringDrawCenterAltExt(192, 112, "hard", "*", 24, 4);
    }
    
    draw_sprite(s33_MenuBorder, 0, camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)));
}

if (state == STATE_MESSAGE)
{
    scrFillScreen(0);
    
    if (messageState == 0)
        draw_sprite(s33_Message, 0, birdX, birdY);
    
    if (messageState == 1)
    {
        draw_sprite(s33_Message, 0, birdX, birdY);
        draw_sprite(s33_Message, 1, 184, 96);
    }
    
    if (messageState == 2)
    {
        if (flicker8by24)
            draw_sprite(s33_Message, 1, 184, 96);
        else
            scrSpriteColored(s33_Message, 1, 184, 96, 1, 1, 0);
    }
    
    if (messageState == 3)
        draw_sprite(s33_MessageWindow, messageImage, 80, 0);
    
    if (messageState == 4)
    {
        draw_sprite(s33_MessageWindow, messageImage, 80, 0);
        scrSetFont(fontFancyNoBG);
        draw_set_color(global.palette[25]);
        draw_text_ext(96, 72, scrMessageWrite(2), 16, 192);
    }
}

if (state == STATE_LEVEL_GEN || state == STATE_ARMY_SETUP || state == STATE_MAP_GEN || state == STATE_WAR_SETUP)
    scrFillScreen(0);

if (state == STATE_MAP || state == STATE_MAP_INTERACT)
{
    draw_rectangle_color(viewx, viewy, (viewx + 384) - 1, (viewy + 8) - 1, c_black, c_black, c_black, c_black, false);
    draw_rectangle_color(viewx, viewy, (viewx + 8) - 1, (viewy + 216) - 1, c_black, c_black, c_black, c_black, false);
    draw_rectangle_color(viewx + 296, viewy, viewx + 384, viewy + 216, c_black, c_black, c_black, c_black, false);
    draw_sprite(s33_MapHUD3, 0, viewx + 304, viewy + 168);
    scrSetFont(fontTall);
    
    if (player == 1)
        draw_set_color(global.palette[9]);
    else
        draw_set_color(global.palette[13]);
    
    if (global.numPlayers == 1)
        draw_text(viewx + 304 + 8, 176, scr33_GetPlayerColor(player, true));
    else
        draw_text(viewx + 304 + 8, 176, scr33_GetPlayerColor(player, false));
    
    if (gold[player] > 99)
        gold[player] = 99;
    
    if ((timer % 6) == 0 && goldDelta != 0)
        goldDelta = approach(goldDelta, 0, 1);
    
    scrSetFont(fontTall);
    draw_set_color(c_white);
    draw_sprite(s33_Gold, 0, viewx + 328 + 16, 176);
    var currGold = gold[player] - goldDelta;
    currGold = string_format(max(0, currGold), 2, 0);
    draw_text(viewx + 360, 176, "00");
    draw_text_bg(viewx + 360, 176, currGold, 0, 8, 16, true);
    draw_sprite(s33_MapMoves, moveMax[player] - moves, viewx + 312, 192);
    
    if (blinkBonusTimer)
        blinkBonusTimer--;
    
    var pos = 0;
    
    for (i = 0; i < NUM_UPGRADES; i++)
    {
        if (upgrades[player][i])
        {
            if (i != blinkBonusIndex || flicker8 || !blinkBonusTimer)
                draw_sprite(s33_Bonuses, i, viewx + 312 + (8 * pos), 200);
            
            pos++;
        }
    }
    
    for (i = pos; i < NUM_UPGRADES; i++)
        draw_sprite(s33_EmptyBonus, 0, viewx + 312 + (8 * i), 200);
    
    draw_sprite(s33_MapHUD4, 0, viewx, viewy + 168);
    scrSetFont(fontFancy);
    
    if (player == 1)
        draw_set_color(global.palette[9]);
    
    if (player == 2)
        draw_set_color(global.palette[13]);
    
    scrDrawTextInput(viewx + 8, 176, scrMessageWrite(3), 0, 0, false);
    
    if (blinkDiskTimer)
        blinkDiskTimer--;
    
    if (subState == 42 && !aiTurn)
    {
        if (flicker8by24)
            draw_set_color(global.palette[10]);
        else
            draw_set_color(global.palette[29]);
        
        draw_rectangle(viewx + 30 + (rSelX * 32), 190, viewx + 49 + (rSelX * 32), 209, false);
    }
    
    for (i = 0; i < ds_list_size(unitPool[player]); i++)
    {
        var unitType = ds_list_find_value(unitPool[player], i);
        
        if (i != blinkDiskIndex || flicker8 || !blinkDiskTimer)
            draw_sprite(unitList[unitType].iconSprite, player - 1, viewx + 32 + (i * 32), 192);
    }
    
    var i = ds_list_size(unitPool[player]);
    
    while (i < POOL_SIZE)
    {
        draw_sprite(s33_EmptyIcon, 0, viewx + 32 + (i * 32), 192);
        i++;
    }
    
    if (state == STATE_MAP && subState == 2 && !aiTurn && generalX[player] == castleX[player] && generalY[player] == castleY[player])
    {
        draw_sprite(s33_MapHUD2, 0, viewx + 304, viewy);
        scrSetFont(fontFancyBold);
        draw_set_color(c_white);
        
        if (lvlMapCamp[player])
            scrStringDrawExt(viewx + 312, 8, "camp", "*", 8, 0);
        else
            scrStringDrawExt(viewx + 312, 8, "castle", "*", 8, 0);
        
        if (lvlMapCamp[player])
            draw_sprite(s33_CampPortrait, player - 1, viewx + 312, 24);
        else
            draw_sprite(s33_CastlePortrait, player - 1, viewx + 312, 24);
        
        draw_set_color(c_white);
        draw_line(viewx + 312, 80, viewx + 375, 80);
        scrSetFont(fontFancy);
        draw_set_color(c_white);
        scrStringDrawExt(viewx + 312, 88, "reserves", "*", 8, 0);
        
        if (!ds_list_empty(reservePool[player]))
        {
            for (i = 0; i < ds_list_size(reservePool[player]); i++)
            {
                var u = ds_list_find_value(reservePool[player], i);
                
                if (i <= 2)
                    draw_sprite(unitList[u].iconSprite, 2, viewx + 312 + (i * 24), 104);
                else
                    draw_sprite(unitList[u].iconSprite, 2, viewx + 312 + ((i - 3) * 24), 128);
            }
        }
        else
        {
            draw_set_color(global.palette[16]);
            scrStringDrawExt(viewx + 312, 104, "none", "*", 8, 0);
        }
    }
    
    var mineHere = instance_position(generalX[player] + 16, generalY[player] + 16, o33_GoldMine);
    
    if (state == STATE_MAP && subState == 2 && !aiTurn && instance_exists(mineHere))
    {
        draw_sprite(s33_MapHUD2, 0, viewx + 304, viewy);
        scrSetFont(fontFancyBold);
        draw_set_color(c_white);
        scrStringDrawExt(viewx + 312, 8, "gold_mine", "*", 8, 0);
        draw_sprite(s33_MinePortrait, player - 1, viewx + 312, 24);
        draw_set_color(c_white);
        draw_line(viewx + 312, 80, viewx + 375, 80);
        scrSetFont(fontFancy);
        draw_set_color(c_white);
        draw_text_ext(viewx + 312, 88, scrStringExt("mine_desc", mineHere.v1, 64, 0), 8, 64);
    }
    
    if (state == STATE_MAP_INTERACT && instance_exists(mapObj) && !aiTurn)
    {
        if (mapObj.type == MO_SCROLL && subState == 31)
        {
            draw_sprite(s33_MapHUD2, 0, viewx + 304, viewy);
            scrSetFont(fontFancyBold);
            draw_set_color(c_white);
            draw_text(viewx + 312, 8, selUpgradeName);
            scrSetFont(fontFancy);
            draw_set_color(c_white);
            draw_text_ext(viewx + 312, 24, selUpgradeDesc, 8, 64);
            draw_set_color(c_white);
            draw_line(viewx + 312, 112, viewx + 375, 112);
            
            if (flicker8by24)
                draw_set_color(global.palette[10]);
            else
                draw_set_color(global.palette[29]);
            
            draw_rectangle(viewx + 310 + (24 * selX), 126, viewx + 329 + (24 * selX), 145, false);
            scrSetFont(fontFancy);
            draw_set_color(c_white);
            
            for (i = 0; i < upgradesAvail; i++)
                draw_sprite(s33_Upgrades, scroll[i], viewx + 312 + (i * 24), 128);
        }
        
        if (mapObj.type == MO_TAVERN && (subState == 41 || subState == 42))
        {
            draw_sprite(s33_MapHUD2, 0, viewx + 304, viewy);
            
            if (instance_exists(selUnit))
            {
                scrSetFont(fontFancyBold);
                draw_set_color(c_white);
                draw_text(viewx + 312, 8, string(selUnit.name));
                
                for (i = 0; i < array_length(selUnit.shotSequence); i++)
                {
                    if (selUnit.shotSequence[i] == UnknownEnum.Value_1)
                    {
                        draw_sprite(s33_MiscIcons, 1, viewx + 312 + (24 * i), 24);
                    }
                    else
                    {
                        draw_set_color(c_black);
                        draw_rectangle(viewx + 312 + (24 * i), 24, viewx + 312 + (24 * i) + 15, 39, false);
                        draw_sprite(selUnit.projSprite, player - 1, viewx + 312 + (24 * i), 24);
                    }
                    
                    if (i != (array_length(selUnit.shotSequence) - 1))
                        draw_sprite(s33_MiscIcons, 2, viewx + 328 + (24 * i), 24);
                }
                
                scrSetFont(fontFancy);
                draw_set_color(global.palette[11]);
                scrStringDrawExt(viewx + 312, 48, "melee_stat", selUnit.meleeDamage, 8, 0);
                
                if (player == 1)
                    draw_set_color(global.palette[17]);
                else
                    draw_set_color(global.palette[21]);
                
                var yShift;
                
                if (selUnit.rangeDamage > 0)
                {
                    scrStringDrawExt(viewx + 312, 56, "range_stat", selUnit.rangeDamage, 8, 0);
                    yShift = 8;
                }
                else
                {
                    yShift = 0;
                }
                
                draw_set_color(global.palette[10]);
                scrStringDrawExt(viewx + 312, 56 + yShift, "hp_stat", selUnit.hpMax, 8, 0);
                draw_set_color(global.palette[8]);
                
                if (selUnit.waterSafe)
                    scrStringDrawExt(viewx + 312, 64 + yShift, "aquamove", "*", 8, 0);
                
                if (selUnit.poisonous)
                    scrStringDrawExt(viewx + 312, 64 + yShift, "poison", "*", 8, 0);
                
                if (selUnit.mining > 1)
                {
                    draw_text(viewx + 312, 64, string(selUnit.mining) + "X   " + string(selUnit.mining) + "X");
                    draw_sprite(s33_Gold, 1, viewx + 328, 64 + yShift);
                    draw_sprite(s33_Crystals, 1, viewx + 368, 64 + yShift);
                }
                
                if (selUnit.immobile)
                    scrStringDrawExt(viewx + 312, 64 + yShift, "rigid", "*", 8, 0);
                
                if (selUnit.lifeDrain)
                    scrStringDrawExt(viewx + 312, 64 + yShift, "hp_drain", "*", 8, 0);
                
                if (selUnit.stunner)
                    scrStringDrawExt(viewx + 312, 64 + yShift, "stun", "*", 8, 0);
                
                draw_set_color(c_white);
                draw_line(viewx + 312, 88, viewx + 375, 88);
            }
            
            if (flicker8by24 || subState == 42)
                draw_set_color(global.palette[10]);
            else
                draw_set_color(global.palette[29]);
            
            draw_rectangle(viewx + 310 + (24 * selX), 102 + (40 * selY), viewx + 329 + (24 * selX), 121 + (40 * selY), false);
            scrSetFont(fontFancy);
            draw_set_color(c_white);
            
            for (i = 0; i < 3; i++)
            {
                var u;
                
                if (i == 0)
                    u = mapObj.v1;
                
                if (i == 1)
                    u = mapObj.v2;
                
                if (i == 2)
                    u = mapObj.v3;
                
                draw_sprite(unitList[u].iconSprite, player - 1, viewx + 312 + (i * 24), 104);
                draw_sprite(s33_Gold, 1, viewx + 312 + (i * 24), 128);
                draw_text(viewx + 320 + (i * 24), 128, string(unitList[u].cost));
            }
            
            draw_sprite(s33_MiscIcons, 0, viewx + 312, 144);
        }
    }
    
    if (subState == 9)
    {
        var step = min(4, floor(stateTimer / 8));
        var centerX = generalX[1] + 16;
        var centerY = generalY[1] + 16;
        var _r_width = zoom_blackout_w[step] * 16;
        var _r_height = zoom_blackout_h[step] * 16;
        var _x = centerX - 400;
        draw_rectangle_color(_x, viewy, (_x + _r_width) - 1, (viewy + 216) - 1, c_black, c_black, c_black, c_black, false);
        _x = (centerX + 400) - _r_width;
        draw_rectangle_color(_x, viewy, (_x + _r_width) - 1, (viewy + 216) - 1, c_black, c_black, c_black, c_black, false);
        var _y = centerY - 320;
        draw_rectangle_color(viewx, _y, (viewx + 384) - 1, (_y + _r_height) - 1, c_black, c_black, c_black, c_black, false);
        _y = (centerY + 320) - _r_height;
        draw_rectangle_color(viewx, _y, (viewx + 384) - 1, (_y + _r_height) - 1, c_black, c_black, c_black, c_black, false);
    }
}

if (state == STATE_PLAY)
{
    if (subState == SUB_CHOOSE && !scout && !aiTurn)
    {
        var numUnits = ds_list_size(battleList[player]);
        var xLeft = (384 - ((numUnits * 24) + 8)) / 2;
        draw_sprite(s33_BattleHUD, 0, (viewx + xLeft) - 8, viewy + 184);
        
        for (var i = 0; i < ds_list_size(battleList[player]); i++)
        {
            if (i == (ds_list_size(battleList[player]) - 1))
                draw_sprite(s33_BattleHUD, 2, viewx + xLeft + (24 * i), viewy + 184);
            else
                draw_sprite(s33_BattleHUD, 1, viewx + xLeft + (24 * i), viewy + 184);
        }
        
        if (!ds_list_empty(battleList[player]))
        {
            for (var i = 0; i < ds_list_size(battleList[player]); i++)
            {
                var u = ds_list_find_value(battleList[player], i);
                
                if (instance_exists(u))
                {
                    if (i == uIndex[player])
                    {
                        draw_set_color(global.palette[10]);
                        draw_rectangle((xLeft + (24 * i) + viewx) - 2, 190 + viewy, xLeft + (24 * i) + viewx + 17, 209 + viewy, false);
                        draw_sprite(s33_BattleHUD, 3, viewx, viewy);
                        scrSetFont(fontFancy);
                        
                        for (var j = 0; j < array_length(u.shotSequence); j++)
                        {
                            if (u.shotSequence[j] == UnknownEnum.Value_1)
                                draw_sprite(s33_MiscIcons, 1, viewx + 8 + (24 * j), viewy + 8);
                            else
                                draw_sprite(u.projSprite, player - 1, viewx + 8 + (24 * j), viewy + 8);
                            
                            if (j != (array_length(u.shotSequence) - 1))
                                draw_sprite(s33_MiscIcons, 2, viewx + 24 + (24 * j), viewy + 8);
                        }
                        
                        draw_set_color(global.palette[11]);
                        scrStringDrawVal(viewx + 8, viewy + 24, "melee_stat", u.meleeDamage + u.bolstered);
                        
                        if (player == 1)
                            draw_set_color(global.palette[17]);
                        else
                            draw_set_color(global.palette[21]);
                        
                        var yShift;
                        
                        if (u.rangeDamage > 0)
                        {
                            scrStringDrawExt(viewx + 8, viewy + 32, "range_stat", u.rangeDamage, 8, 0);
                            yShift = 8;
                        }
                        else
                        {
                            yShift = 0;
                        }
                        
                        draw_set_color(c_white);
                        draw_set_color(global.palette[8]);
                        
                        if (u.waterSafe)
                            scrStringDrawExt(viewx + 8, viewy + 32 + yShift, "aquamove", "*", 8, 0);
                        
                        if (u.poisonous)
                            scrStringDrawExt(viewx + 8, viewy + 32 + yShift, "poison", "*", 8, 0);
                        
                        if (u.mining > 1)
                        {
                            draw_text(viewx + 8, viewy + 32 + yShift, string(u.mining) + "X   " + string(u.mining) + "X");
                            draw_sprite(s33_Gold, 1, viewx + 24, viewy + 32 + yShift);
                            draw_sprite(s33_Crystals, 1, viewx + 64, viewy + 32 + yShift);
                        }
                        
                        if (u.immobile)
                            scrStringDrawExt(viewx + 8, viewy + 32 + yShift, "rigid", "*", 8, 0);
                        
                        if (u.lifeDrain)
                            scrStringDrawExt(viewx + 8, viewy + 32 + yShift, "hp_drain", "*", 8, 0);
                        
                        if (u.stunner)
                            scrStringDrawExt(viewx + 8, viewy + 32 + yShift, "stun", "*", 8, 0);
                    }
                    
                    var currLeadership = leadership[player];
                    
                    if (mode == MODE_WAR && inCastle == player)
                        currLeadership++;
                    
                    if (i < currLeadership)
                        draw_sprite(u.iconSprite, player - 1, xLeft + (24 * i) + camera_get_view_x(view_get_camera(0)), 192 + camera_get_view_y(view_get_camera(0)));
                    else
                        draw_sprite(u.iconSprite, 2, xLeft + (24 * i) + viewx, 192 + viewy);
                }
            }
        }
    }
    
    if (subState == SUB_AIM)
    {
        if (shotMode == UnknownEnum.Value_2)
        {
            with (currUnit)
            {
                if (projCost > 0)
                {
                    var unitX = true_round(x + radius);
                    var unitY = true_round(y + radius);
                    draw_set_color(c_black);
                    draw_rectangle(unitX - 8, (unitY + radius) - 4, unitX + 7, unitY + radius + 3, false);
                    draw_set_color(global.palette[4]);
                    draw_text(unitX - 8, ((unitY + radius) - 4) + 1 + global.jpvoff, string(projCost));
                    draw_sprite(s33_Crystals, 1, unitX, (unitY + radius) - 4);
                }
            }
            
            if (!aiTurn)
            {
                var cancelMessage = scrString("cancel_message");
                cancelMessage = string_line_breaks(cancelMessage, 8, 2);
                var messageWidth = max(string_length(cancelMessage[0]), string_length(cancelMessage[1]));
                draw_set_color(c_black);
                draw_rectangle((viewx + 384) - (8 * messageWidth), viewy, viewx + 384, viewy + 15, false);
                draw_set_color(global.palette[4]);
                draw_set_halign(fa_right);
                draw_text(viewx + 384, viewy + 1, cancelMessage[0]);
                draw_text(viewx + 384, viewy + 9, cancelMessage[1]);
                draw_set_halign(fa_left);
            }
        }
        
        if (instance_exists(blocking))
            draw_sprite(s33_Aimer, 1, true_round(aimX), true_round(aimY));
        else if (shotMode == UnknownEnum.Value_1)
            draw_sprite(s33_Aimer, 0, true_round(aimX), true_round(aimY));
        else if (shotMode == UnknownEnum.Value_2 && instance_exists(currUnit))
            draw_sprite(currUnit.projSprite, player - 1, true_round(aimX - 7), true_round(aimY - 7));
    }
    
    if (subState == SUB_CHARGE_START || subState == SUB_CHARGE)
    {
        if (instance_exists(blocking))
        {
            draw_sprite(s33_Aimer, 1, true_round(aimX), true_round(aimY));
        }
        else if (instance_exists(currUnit))
        {
            if (pow == maxPow)
            {
                for (var i = 0; i < array_length(powBallX); i++)
                    draw_sprite(s33_ChargeBall, flicker10 + 2, true_round(powBallX[i]), true_round(powBallY[i]));
            }
            else
            {
                for (var i = 0; i < array_length(powBallX); i++)
                    draw_sprite(s33_ChargeBall, powBallCharge[i], true_round(powBallX[i]), true_round(powBallY[i]));
            }
        }
        
        if (subState == SUB_CHARGE && timeoutTimer >= (TIMEOUT_LENGTH - 180))
        {
            var countDown = floor((TIMEOUT_LENGTH - timeoutTimer) / 60) + 1;
            draw_set_color(c_white);
            scrSetFont(fontFancy);
            draw_text_bg_centered(viewx + 192, viewy + 104, scrStringVal("timeout_warning", countDown), 0, 8, 8, false);
        }
    }
    
    if (scout)
    {
        draw_sprite(s33_Directions, 0, viewx + 160, viewy);
        draw_sprite(s33_Directions, 1, viewx + 160, viewy + 152);
        draw_sprite(s33_Directions, 2, viewx, viewy + 76);
        draw_sprite(s33_Directions, 3, viewx + 320, viewy + 76);
    }
    
    if (goldTimer)
    {
        goldTimer--;
        draw_set_color(c_black);
        
        if ((floor(goldTimer / 8) % 2) == 1)
            draw_set_color(c_white);
        
        draw_rectangle(viewx + 336, viewy + 16, viewx + 383, viewy + 23, false);
        scrSetFont(fontDefault);
        draw_set_color(c_white);
        
        if (gold[player] > 99)
            gold[player] = 99;
        
        draw_text(viewx + 360, viewy + 16 + 1 + global.jpvoff, string(gold[player]));
        draw_sprite(s33_Gold, 2, viewx + 344, viewy + 16);
    }
    else if (crystalTimer || subState == SUB_CHOOSE || subState == SUB_AIM)
    {
        if (crystalStart[player] > 0)
        {
            draw_set_color(c_black);
            
            if (crystalTimer)
            {
                crystalTimer--;
                
                if ((floor(crystalTimer / 8) % 2) == 1)
                    draw_set_color(c_white);
            }
            
            draw_rectangle(viewx + 336, viewy + 16, viewx + 383, viewy + 23, false);
            scrSetFont(fontDefault);
            draw_set_color(c_white);
            draw_text(viewx + 360, viewy + 16 + 1 + global.jpvoff, string(crystals[player]));
            draw_sprite(s33_Crystals, 2, viewx + 344, viewy + 16);
        }
    }
    
    if (crystalTimer > (CRYSTAL_COLLECT_TIME - CRYSTAL_RISE_TIME))
    {
        scrSetFont(fontDefault);
        draw_set_color(global.palette[4]);
        var timeRising = CRYSTAL_COLLECT_TIME - crystalTimer;
        draw_text(crystalX - 8, (crystalY - 4 - timeRising) + 1, string(crystalTotal));
        draw_sprite(s33_Crystals, 1, crystalX, crystalY - 4 - timeRising);
    }
    
    if (goldTimer > (GOLD_COLLECT_TIME - GOLD_RISE_TIME))
    {
        scrSetFont(fontDefault);
        draw_set_color(global.palette[3]);
        var timeRising = GOLD_COLLECT_TIME - goldTimer;
        draw_text(goldX - 8, (goldY - 4 - timeRising) + 1, string(goldTotal));
        draw_sprite(s33_Gold, 1, goldX, goldY - 4 - timeRising);
    }
    
    if (msgTimer)
    {
        msgTimer--;
        draw_set_color(c_white);
        scrSetFont(fontFancy);
        
        if (flicker8by24)
            draw_text_bg_centered(viewx + 192, viewy + 104, msgContent, 0, 8, 8, false);
    }
}

if (state == STATE_MATCH_OVER)
{
    scrSetFont(fontFancyBold);
    
    if (stateTimer >= 80 || flicker8)
    {
        if (winner == 1)
            loser = 2;
        else
            loser = 1;
        
        if (metaMode == META_STORY && mode == MODE_SKIRMISH)
        {
            scrStringDrawCenterAltExt(viewx + 192, viewy + 104, "battle_end", "*", 40, 4);
        }
        else if (winner >= 1)
        {
            if (numPlayers == 1 && winner == 1)
                draw_text_ce(viewx + 192, viewy + 104, scrString("you_win_battle"), 4);
            else
                draw_text_ce(viewx + 192, viewy + 104, scrStringVal("win_battle", scr33_GetPlayerColor(winner)), 4);
        }
        else if (winner == 0)
        {
            scrStringDrawCenterAltExt(viewx + 192, viewy + 104, "draw_battle", winner, 40, 4);
        }
        else if (winner == -1)
        {
            scrStringDrawCenterAltExt(viewx + 192, viewy + 104, "stalemate_battle", winner, 40, 4);
        }
    }
}

if (state == STATE_WAR_OVER)
{
    if (campaignWinner == 1)
        scrFillScreen(global.palette[25]);
    else if (campaignWinner == 2)
        scrFillScreen(global.palette[29]);
    else
        scrFillScreen(global.palette[30]);
    
    draw_set_color(c_white);
    scrSetFont(fontFancyBold);
    
    if (stateTimer >= 80 || flicker8)
    {
        if (campaignWinner >= 1)
        {
            if (metaMode == META_STORY && campaignWinner == 1)
                scrStringDrawCenterAltExt(viewx + 192, viewy + 104, "win_scenario", "*", 40, 4);
            else if (metaMode == META_STORY && campaignWinner == 2)
                scrStringDrawCenterAltExt(viewx + 192, viewy + 104, "fail_scenario", "*", 40, 4);
            else
                draw_text_ce(viewx + 192, viewy + 104, scrStringVal("win_war", scr33_GetPlayerColor(campaignWinner)), 4);
        }
        else if (campaignWinner == -1)
        {
            scrStringDrawCenterAltExt(viewx + 192, viewy + 104, "draw_war", "*", 40, 4);
        }
    }
}

if (state == STATE_ENDING)
{
    draw_set_color(c_black);
    draw_rectangle(0, 0, 384, 216, false);
    draw_set_color(c_white);
    draw_set_color(global.palette[11]);
    draw_rectangle(0, 0, 192, 216, false);
    
    with (cutUnit)
    {
        scrSpriteColored(sprite_index, image_index, x, y + 2, image_xscale, image_yscale, 0);
        draw_self();
        draw_set_color(c_white);
        scrSetFont(other.fontFancy);
        draw_text_centered(96, 128, string_even(other.unitList[type].name, 2), 8);
    }
}

if (debugOn)
{
    debugArray = false;
    var i = 0;
    
    with (o33_Tavern)
    {
        other.debugArray[i][0] = x;
        other.debugArray[i][1] = y;
        i++;
    }
    
    if (is_array(debugArray))
    {
        for (i = 0; i < array_length(debugArray); i++)
        {
            for (var j = 0; j <= 1; j++)
                draw_text(viewx + (j * 64), viewy + (i * 8), string(debugArray[i][j]));
        }
    }
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_2
}
