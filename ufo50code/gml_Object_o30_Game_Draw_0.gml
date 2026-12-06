draw_set_color(c_white);
scrSetFont(fontDefault);

if (state == STATE_INTRO)
    draw_clear(c_black);

if (state == STATE_SETUP || state == STATE_2P_SETUP || state == STATE_PREP_FIGHT)
    draw_clear(c_black);

if (state == STATE_GAMBLE || state == STATE_2P_GAMBLE)
{
    draw_sprite(s30_GambleScreen, INT_FRAME, 0, 0);
    draw_sprite(s30_GambleScreen, INT_MESSAGE, 0, 0);
    var msg = scrMessageWrite(2);
    scrDrawTextInput(MESSAGE_LEFT, MESSAGE_TOP, msg, controller - 1, 0, false);
    scrStringDraw(GEAR_TEXT_X, GEAR_TEXT_Y, "gear");
    var g = 0;
    
    for (var j = 0; j < GEAR_Y_NUM; j++)
    {
        for (var i = 0; i < GEAR_X_NUM; i++)
        {
            var selected;
            
            if (gearSelX == i && gearSelY == j)
                selected = true;
            else
                selected = false;
            
            var xPos = GEAR_LEFT_X + (i * (TILE_WIDTH + TILE_X_MARGIN));
            var yPos = GEAR_TOP_Y + (j * (TILE_HEIGHT + TILE_Y_MARGIN));
            
            if (gearFlash[g])
                gearFlash[g]--;
            
            if (selected)
            {
                var blink;
                
                if (gearBlink[g])
                    blink = false;
                else
                    blink = flicker16;
                
                if (gear[g] > 0 || (gearFlash[g] && flicker8))
                    draw_sprite(s30_GambleTile, TILE_GEAR_SEL + blink, xPos, yPos);
                else if (gear[g] == 0)
                    draw_sprite(s30_GambleTile, TILE_NO_GEAR_SEL + blink, xPos, yPos);
            }
            else if (gear[g] > 0 || (gearFlash[g] && flicker8))
            {
                draw_sprite(s30_GambleTile, TILE_GEAR, xPos, yPos);
            }
            else if (gear[g] == 0)
            {
                draw_sprite(s30_GambleTile, TILE_NO_GEAR, xPos, yPos);
            }
            
            if (gear[g] >= 0 || (gearFlash[g] && flicker8))
            {
                var displayIcon = GEAR_ICONS[g];
                
                if (g == SPREAD && gear[g] == 2)
                    displayIcon += SPREAD_ICON_SHIFT;
                
                if (g == DAMAGE && gear[g] == 2)
                    displayIcon += DAMAGE_ICON_SHIFT;
                
                if (gear[g] > 0 || (gearFlash[g] && flicker8))
                    draw_sprite(s30_GearIcons, displayIcon, xPos, yPos);
                else
                    draw_sprite(s30_GearIcons, displayIcon + 1, xPos, yPos);
            }
            
            if (gear[g] >= 0 && SHOW_METER)
            {
                var blink = false;
                
                if (flicker8 && gearBlink[g])
                    blink = true;
                
                if (gearBlink[g])
                    gearBlink[g]--;
                
                if (GEAR_LEVELS[g] == 1)
                    draw_sprite(s30_GambleTile, (TILE_METER_0_1 + gear[g]) - blink, xPos, yPos);
                
                if (GEAR_LEVELS[g] == 2)
                    draw_sprite(s30_GambleTile, (TILE_METER_0_2 + gear[g]) - blink, xPos, yPos);
                
                if (GEAR_LEVELS[g] == 4)
                    draw_sprite(s30_GambleTile, (TILE_METER_0_4 + gear[g]) - blink, xPos, yPos);
            }
            
            if (gear[g] >= 0 && gear[g] < GEAR_LEVELS[g] && SHOW_PRICES)
            {
                draw_set_halign(fa_right);
                var displayPrice = GEAR_PRICE[g][gear[g]];
                
                if (gearSale[g])
                    displayPrice -= SALE_DISCOUNT;
                
                if (gearHike[g])
                    displayPrice += HIKE_AMOUNT;
                
                displayPrice = max(displayPrice, MIN_PRICE);
                
                if (displayPrice > money)
                    draw_set_color(global.palette[16]);
                
                draw_text(xPos + GEAR_PRICE_X, yPos + GEAR_PRICE_Y, string(displayPrice));
                draw_set_color(c_white);
                draw_set_halign(fa_left);
            }
            
            if (gearSale[g] && gear[g] < GEAR_LEVELS[g] && SHOW_PRICES)
            {
                draw_set_color(global.palette[2]);
                var str = scrStringExt("sale", "*", 4, 0);
                draw_text_bg(xPos + GEAR_SALE_X, yPos + GEAR_SALE_Y, str, global.palette[17], 8, 8, 0);
                draw_set_color(c_white);
            }
            
            if (gearHike[g] && gear[g] < GEAR_LEVELS[g] && SHOW_PRICES)
            {
                draw_set_color(global.palette[6]);
                var str = scrStringExt("hike", "*", 4, 0);
                draw_text_bg(xPos + GEAR_SALE_X, yPos + GEAR_SALE_Y, str, global.palette[31], 8, 8, 0);
                draw_set_color(c_white);
            }
            
            g++;
        }
    }
    
    if (lvl <= 2 || numPlayers == 2)
        scrStringDrawExt(THREAT_TEXT_X, THREAT_TEXT_Y, "next_fight", "*", 10, 0);
    else if (lvl == LAST_LEVEL)
        scrStringDrawExt(THREAT_TEXT_X, THREAT_TEXT_Y, "last_fight", "*", 10, 0);
    else
        scrStringDrawExt(THREAT_TEXT_X, THREAT_TEXT_Y, "fight_num", lvl, 10, 0);
    
    var t = 0;
    
    for (var j = 0; j < THREAT_Y_NUM; j++)
    {
        for (var i = 0; i < THREAT_X_NUM; i++)
        {
            if (lvl == LAST_LEVEL)
            {
                if (i == 0 && j == 0)
                    continue;
                
                if (i == 1 && j == 0)
                    continue;
                
                if (i == 0 && j == 1)
                    continue;
                
                if (i == 1 && j == 1)
                    continue;
            }
            
            var xPos = THREAT_LEFT_X + (i * (TILE_WIDTH + TILE_X_MARGIN));
            var yPos = THREAT_TOP_Y + (j * (TILE_HEIGHT + TILE_Y_MARGIN));
            
            if (threatBlink[t])
                threatBlink[t]--;
            
            var threatType = threat[t][TYPE];
            var threatAmt = threat[t][AMT];
            
            if (threatType >= 0)
            {
                if (!threatBlink[t] || flicker8)
                {
                    draw_sprite(s30_GambleTile, TILE_THREAT, xPos, yPos);
                    draw_sprite(s30_ThreatIcons, THREAT_ICONS[threatType], xPos, yPos);
                    
                    if (threatAmt > 0)
                    {
                        draw_set_halign(fa_right);
                        draw_text(xPos + THREAT_AMT_X, yPos + THREAT_AMT_Y, string(threatAmt));
                        draw_set_halign(fa_left);
                    }
                }
            }
            
            t++;
        }
    }
    
    if (lvl == LAST_LEVEL)
        draw_sprite(s30_BossTile, 0, THREAT_LEFT_X, THREAT_TOP_Y);
}

if (state == STATE_GAMBLE)
{
    if (selX == 0)
        draw_sprite(s30_GambleScreen, INT_SPEND_SEL + flicker16, 0, 0);
    else
        draw_sprite(s30_GambleScreen, INT_SPEND, 0, 0);
    
    scrStringDraw(SPEND_LEFT, SPEND_TOP, "spend");
    draw_sprite(s30_GambleScreen, INT_MONEY, 0, 0);
    draw_set_color(global.palette[12]);
    draw_text(MONEY_LEFT, MONEY_TOP, string(money - moneyDelta));
    draw_set_color(c_white);
    
    if (selX == 1)
        draw_sprite(s30_GambleScreen, INT_RAISE_PRIZE_SEL + flicker16, 0, 0);
    else
        draw_sprite(s30_GambleScreen, INT_RAISE_PRIZE, 0, 0);
    
    scrStringDraw(RAISE_PRIZE_LEFT, RAISE_PRIZE_TOP, "raise_prize");
    draw_sprite(s30_GambleScreen, INT_PRIZE, 0, 0);
    draw_set_color(global.palette[14]);
    draw_text(PRIZE_LEFT, PRIZE_TOP, string(prize - prizeDelta));
    draw_set_color(c_white);
    
    if (selX == 2)
        draw_sprite(s30_GambleScreen, INT_FIGHT_SEL + flicker16, 0, 0);
    else
        draw_sprite(s30_GambleScreen, INT_FIGHT, 0, 0);
    
    scrStringDraw(FIGHT_LEFT, FIGHT_TOP, "fight");
}

if (state == STATE_2P_GAMBLE && subState != 2)
{
    if (!flicker16)
        draw_sprite(s30_GambleScreen, 27 + selX + 1, 0, 0);
    else
        draw_sprite(s30_GambleScreen, 27, 0, 0);
    
    if (dropout)
        draw_sprite(s30_GambleScreen, 32, 0, 0);
    
    if (dropout != controller)
    {
        if (controller == 1)
            draw_set_color(global.palette[9]);
        
        if (controller == 2)
            draw_set_color(global.palette[5]);
        
        scrStringDrawExt(64, 184, "p" + string(controller), "*", 2, 0);
        draw_set_color(c_white);
    }
    
    if (!dropout)
        scrStringDrawCE(152, 184, "raise_stakes", 4);
    
    if (dropout != controller)
    {
        if (fighter != controller)
            scrStringDrawCE(272, 184, "drop_out", 4);
        else
            scrStringDrawCE(152, 184, "fight_exc", 4);
    }
}

if (state == STATE_GAME_OVER)
{
    if (subState >= 3)
    {
        scrFillScreen(0);
        scrSetFont(fontTall);
        
        if (numPlayers == 1)
        {
            scrStringDrawCenterAltExt(192, 80, "game_over", "*", 20, 4);
            scrSetFont(global.fontDefault);
            
            if (selY == 0)
                draw_set_color(global.palette[12]);
            else
                draw_set_color(global.palette[8]);
            
            scrStringDrawCenterAltExt(192, 120, "try_again", "*", 20, 4);
            
            if (selY == 1)
                draw_set_color(global.palette[12]);
            else
                draw_set_color(global.palette[8]);
            
            scrStringDrawCenterAltExt(192, 136, "quit", "*", 20, 4);
        }
        else
        {
            scrStringDrawCenterAltExt(192, 96, "player_loss", controller, 20, 4);
        }
    }
    
    scrSetFont(fontTall);
    draw_set_color(c_white);
    
    if (numPlayers == 1)
    {
        str = scrStringVal("prize", prize);
        draw_text(PRIZE_X, PRIZE_Y, str);
    }
    
    draw_set_halign(fa_right);
    var str = scrStringVal("enemies", enemiesLeft);
    draw_text(ENEMIES_X, ENEMIES_Y, str);
    draw_set_halign(fa_left);
}

if (state == STATE_FIGHT || state == STATE_GAME_OVER)
{
    scrSetFont(fontDefault);
    
    if (numPlayers == 2)
    {
        if (controller == 1)
        {
            draw_set_color(global.palette[9]);
            scrStringDrawExt(CURR_PLAYER_X, CURR_PLAYER_Y, "p1", "*", 2, 0);
        }
        
        if (controller == 2)
        {
            draw_set_color(global.palette[5]);
            scrStringDrawExt(CURR_PLAYER_X, CURR_PLAYER_Y, "p2", "*", 2, 0);
        }
    }
    
    draw_set_color(c_white);
    
    if (numPlayers == 1)
        draw_text(LVL_X, LVL_Y, scrStringExt("level_abbrev", "*", 3, 0) + "-" + string(lvl));
    
    draw_sprite(s30_HPMeter, 2, HP_X - 16, HP_Y - 8);
    
    for (var i = 0; i < 30; i++)
        draw_sprite(s30_HPMeter, 0, HP_X + (4 * i), HP_Y);
    
    var numBars = ceil(hp / 5);
    
    if (numBars < 0)
        numBars = 0;
    
    for (var i = 0; i < numBars; i++)
        draw_sprite(s30_HPMeter, 1, HP_X + (4 * i), HP_Y);
    
    scrStringDrawExt(MINE_X, MINE_Y, "bomb", "*", 5, 0);
    
    for (var i = 0; i < 15; i++)
        draw_sprite(s30_MineMeter, 0, MINE_X + 40 + (8 * i), MINE_Y);
    
    for (var i = 0; i < mines; i++)
        draw_sprite(s30_MineMeter, 1, MINE_X + 40 + (8 * i), MINE_Y);
}

if (state == STATE_WIN_MATCH)
{
    draw_set_color(global.palette[floor(palIndex)]);
    scrSetFont(fontTall);
    
    if (numPlayers == 1)
    {
        if (subState < 2 && prizeDisplay)
        {
            if (lvl == LAST_LEVEL)
            {
                scrStringDrawCenterAltExt(192, 88, "final_winnings", "*", 20, 4);
                draw_text_centered(192, 112, string_even(string(prizeDisplay + money), 3), 8);
            }
            else
            {
                scrStringDrawCenterAltExt(192, 88, "you_win", "*", 20, 4);
                draw_text_centered(192, 112, string_even(string(prizeDisplay), 3), 8);
            }
        }
    }
    else
    {
        scrStringDrawCenterAltExt(192, 88, "player_win", controller, 20, 4);
    }
}

if (state == STATE_WIN_GAME)
{
    draw_sprite(s30_Ending, cutImage, 0, 0);
    var str = scrMessageWrite(4);
    scrSetFont(global.fontDefault);
    draw_set_color(c_white);
    draw_text_ext(16, 192, str, 8, 352);
    
    if (textMessagePos >= textMessageLength && textMessageFull != "")
        draw_sprite(sArrowMore, 0, 352, 205);
}

if (state == STATE_2P_STATS)
{
    draw_sprite(s30_2PStats, 0, 0, 0);
    scrSetFont(fontTall);
    draw_set_color(c_white);
    scrStringDrawExt(128, 80, "wins", "*", 6, 0);
    scrStringDrawExt(128, 120, "losses", "*", 6, 0);
    draw_set_color(global.palette[9]);
    scrStringDrawExt(200, 40, "p1", "*", 2, 0);
    draw_set_color(global.palette[5]);
    scrStringDrawExt(240, 40, "p2", "*", 2, 0);
    
    for (var i = 0; i < wins[1]; i++)
    {
        if (!winTimer[1] || flicker8)
            draw_sprite(s30_WinLossIcons, 0, 200 + (8 * i), 80);
    }
    
    for (var i = 0; i < wins[2]; i++)
    {
        if (!winTimer[2] || flicker8)
            draw_sprite(s30_WinLossIcons, 0, 240 + (8 * i), 80);
    }
    
    for (var i = 0; i < losses[1]; i++)
    {
        if (!lossTimer[1] || flicker8)
            draw_sprite(s30_WinLossIcons, 1, 200 + (8 * i), 120);
    }
    
    for (var i = 0; i < losses[2]; i++)
    {
        if (!lossTimer[2] || flicker8)
            draw_sprite(s30_WinLossIcons, 1, 240 + (8 * i), 120);
    }
    
    if (wins[1] < 2 && wins[2] < 2 && losses[1] < 2 && losses[2] < 2)
    {
        scrSetFont(global.fontDefault);
        draw_set_color(c_white);
        scrStringDrawExt(40, 168, "2p_instruct_1", "*", 38, 0);
        scrStringDrawExt(40, 176, "2p_instruct_2", "*", 38, 0);
    }
    else if (wins[1] >= 2 || losses[2] >= 2)
    {
        scrSetFont(global.fontTall);
        draw_set_color(global.palette[9]);
        var str = scrStringExt("2p_winner", 1, 38, 4);
        draw_text_centered(192, 168, str, 8);
    }
    else
    {
        scrSetFont(global.fontTall);
        draw_set_color(global.palette[5]);
        var str = scrStringExt("2p_winner", 2, 38, 4);
        draw_text_centered(192, 168, str, 8);
    }
}
