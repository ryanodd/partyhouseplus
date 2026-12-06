if (state != STATE_INTRO && state != STATE_LEVEL_GEN && state != STATE_JOB_SELECTION && state != STATE_SEED_SELECTION)
{
    scrSetFont(font20);
    draw_set_color(c_white);
    draw_rectangle(8, 12, 104, 100, true);
    draw_set_color(c_white);
    
    if (numPlayers == 1)
    {
        if (!practiceMode)
            draw_text_bg(16, 8, scrStringExt("job", 0, 8, 0) + "-" + string(job), 0, 8, 8, 1);
        else
            draw_text_bg(16, 8, scrStringExt("practice", 0, 8, 0), 0, 8, 8, 1);
    }
    else if (numPlayers == 2 && holdUp && state == STATE_CARD_SELECT)
    {
        draw_text_bg(16, 8, scrStringExt("player", 0, 8, 0) + "-" + string(!cp + 1), 0, 8, 8, 1);
    }
    else if (numPlayers == 2)
    {
        draw_text_bg(16, 8, scrStringExt("player", 0, 8, 0) + "-" + string(cp + 1), 0, 8, 8, 1);
    }
    
    draw_set_color(c_white);
    draw_rectangle(8, 112, 104, 207, true);
    
    if (treasure[cp] >= 2)
        draw_set_color(c_white);
    else
        draw_set_color(global.palette[16]);
    
    draw_rectangle(312, 12, 376, 207, true);
    draw_set_color(c_black);
    draw_rectangle(320, 8, 344, 15, false);
    
    if (treasure[cp] >= 2)
        draw_set_color(c_white);
    else
        draw_set_color(global.palette[16]);
    
    draw_text_bg(320, 8, scrStringExt("module", 0, 6, 0), 0, 8, 8, 1);
    scrSetFont(font20);
    var kills;
    
    if (numPlayers == 2 && holdUp && state == STATE_CARD_SELECT)
        kills = points[!cp];
    else
        kills = points[cp];
    
    var pointGoal = 0;
    
    if (numPlayers == 1)
        pointGoal = POINT_GOAL;
    else
        pointGoal = POINT_GOAL_2P;
    
    if (newKillTimer)
    {
        newKillTimer--;
        
        if ((round(newKillTimer / 8) % 2) == 1)
            kills -= newKills;
        
        if (kills < 0)
            kills = 0;
    }
    else
    {
        newKills = 0;
    }
    
    draw_set_color(global.palette[9]);
    scrStringDrawExt(16, 16, "kills", 0, 10, 0);
    
    for (var i = 0; i < min(pointGoal, 10); i++)
        draw_sprite(s20_KillMeter, 0, 16 + (8 * i), 24);
    
    for (var i = 10; i < min(pointGoal, 20); i++)
        draw_sprite(s20_KillMeter, 0, 16 + (8 * (i - 10)), 32);
    
    for (var i = 20; i < pointGoal; i++)
        draw_sprite(s20_KillMeter, 0, 16 + (8 * (i - 20)), 40);
    
    for (var i = 0; i < 10; i++)
    {
        if (i >= kills)
            break;
        
        draw_sprite(s20_KillMeter, 1, 16 + (8 * i), 24);
    }
    
    for (var i = 10; i < 20; i++)
    {
        if (i >= kills)
            break;
        
        draw_sprite(s20_KillMeter, 1, 16 + (8 * (i - 10)), 32);
    }
    
    for (var i = 20; i < kills; i++)
        draw_sprite(s20_KillMeter, 1, 16 + (8 * (i - 20)), 40);
    
    var energy;
    
    if (numPlayers == 2 && holdUp && state == STATE_CARD_SELECT)
        energy = treasure[!cp];
    else
        energy = treasure[cp];
    
    draw_set_color(global.palette[3]);
    scrStringDrawExt(16, 56, "energy", 0, 10, 0);
    
    for (var i = 0; i < TREASURE_MAX; i++)
        draw_sprite(s20_TreasureMeter, 0, 16 + (8 * i), 64);
    
    for (var i = 0; i < energy; i++)
        draw_sprite(s20_TreasureMeter, 1, 16 + (8 * i), 64);
    
    if (numPlayers == 1)
    {
        draw_set_color(global.palette[14]);
        scrStringDrawExt(16, 80, "days", 0, 10, 0);
        
        for (var i = 1; i <= TURN_MAX; i++)
            draw_sprite(s20_TurnMeter, 0, 8 + (8 * i), 88);
        
        for (var i = 1; i <= turns; i++)
            draw_sprite(s20_TurnMeter, 1, 8 + (8 * i), 88);
    }
    else if (numPlayers == 2)
    {
        if (holdUp && state == STATE_CARD_SELECT)
        {
        }
        else
        {
            draw_set_color(global.palette[14]);
            scrStringDrawExt(16, 80, "actions", 0, 10, 0);
            var actionMax;
            
            if (turns == 1)
                actionMax = ACTIONS_PER_TURN - 1;
            else
                actionMax = ACTIONS_PER_TURN;
            
            for (var i = 1; i <= actionMax; i++)
                draw_sprite(s20_ActionMeter, 0, 8 + (8 * i), 88);
            
            var currentAction = actions;
            
            for (var i = 1; i <= currentAction; i++)
                draw_sprite(s20_ActionMeter, 1, 8 + (8 * i), 88);
        }
    }
    
    if (numPlayers == 2 && holdUp && state == STATE_CARD_SELECT)
    {
        for (var i = 0; i <= 7; i++)
        {
            if (verify(deck[!cp][i]))
            {
                var spriteToDraw = deck[!cp][i].sprite_index;
                
                if (superShot[!cp] && (deck[!cp][i].category == CARD_ATTACK || deck[!cp][i].category == CARD_SPECIAL_ATTACK) && deck[!cp][i].active)
                    draw_sprite(spriteToDraw, 2, CARD_LEFT_X + (CARD_DELTA_X * i), CARD_TOP_Y - 16);
                else if (i == 7)
                    draw_sprite(spriteToDraw, !deck[!cp][i].active, CARD_LEFT_X + (CARD_DELTA_X * i) + 8, CARD_TOP_Y - 16);
                else
                    draw_sprite(spriteToDraw, !deck[!cp][i].active, CARD_LEFT_X + (CARD_DELTA_X * i), CARD_TOP_Y - 16);
            }
            
            with (o20_CardSelector)
                visible = false;
            
            scrMessageSet("");
            msgInputs = false;
            draw_set_color(c_white);
            scrSetFont(font20);
            scrStringDrawExt(CARD_LEFT_X, CARD_TOP_Y + 8, "opponent_status", 0, 24, 0);
        }
    }
    else if (state != STATE_PLAYER_HANDOFF)
    {
        for (var i = 0; i <= 7; i++)
        {
            if (verify(deck[cp][i]))
            {
                var spriteToDraw = deck[cp][i].sprite_index;
                
                if (superShot[cp] && (deck[cp][i].category == CARD_ATTACK || deck[cp][i].category == CARD_SPECIAL_ATTACK) && deck[cp][i].active)
                    draw_sprite(spriteToDraw, 2, CARD_LEFT_X + (CARD_DELTA_X * i), CARD_TOP_Y);
                else if (i == 7)
                    draw_sprite(spriteToDraw, !deck[cp][i].active, CARD_LEFT_X + (CARD_DELTA_X * i) + 8, CARD_TOP_Y);
                else
                    draw_sprite(spriteToDraw, !deck[cp][i].active, CARD_LEFT_X + (CARD_DELTA_X * i), CARD_TOP_Y);
            }
        }
        
        drawX = CARD_LEFT_X + (CARD_DELTA_X * selectorX[cp]);
        drawY = CARD_TOP_Y;
        
        with (o20_CardSelector)
        {
            x = drawX;
            y = drawY;
            
            if (other.selectorBlink && other.textMessagePos >= other.textMessageLength)
            {
                visible = true;
                isFlickering = true;
                other.selectorBlink--;
                
                if (other.selectorX[other.cp] == 7)
                    image_index = 2;
            }
            else if (other.state == STATE_CARD_SELECT || other.state == STATE_CARD_USE)
            {
                visible = true;
                isFlickering = false;
                image_index = 0;
                
                if (other.selectorX[other.cp] == 7)
                    image_index = 2;
            }
            else if (other.state == STATE_BUY_SELECT)
            {
                visible = true;
                isFlickering = false;
                image_index = 1;
            }
            else
            {
                visible = false;
                isFlickering = false;
            }
        }
    }
    else if (state == STATE_PLAYER_HANDOFF)
    {
        with (o20_CardSelector)
            visible = false;
    }
    
    for (var i = 0; i < STORE_TOTAL_CARDS; i++)
    {
        if (verify(store[i]))
        {
            var cost = store[i].cost;
            
            if (treasure[cp] >= cost)
                draw_sprite(store[i].sprite_index, 0, 320, STORE_TOP_Y + (STORE_DELTA_Y * i));
            else
                draw_sprite(store[i].sprite_index, 1, 320, STORE_TOP_Y + (STORE_DELTA_Y * i));
            
            var xShift = 0;
            var yShift = 1;
            
            for (var j = 0; j < cost; j++)
            {
                if (treasure[cp] >= cost)
                    draw_sprite(s20_TreasureMeter, 1, 344 + (xShift * 8), STORE_TOP_Y + (8 * yShift) + (STORE_DELTA_Y * i));
                else
                    draw_sprite(s20_TreasureMeter, 0, 344 + (xShift * 8), STORE_TOP_Y + (8 * yShift) + (STORE_DELTA_Y * i));
                
                yShift = !yShift;
                
                if (yShift)
                    xShift++;
            }
        }
    }
    
    var drawX = 320;
    var drawY = STORE_TOP_Y + (STORE_DELTA_Y * sSelectorY);
    
    if (sSelectorY == -1)
        drawX = -32;
    
    with (o20_BuySelector)
    {
        x = drawX;
        y = drawY;
        
        if (other.state == STATE_BUY_SELECT)
            visible = true;
        else
            visible = false;
    }
    
    for (var p = 0; p < 2; p++)
    {
        drawX = (playerX[p] * DELTA_X) + LEFT_X;
        drawY = (playerY[p] * DELTA_Y) + TOP_Y;
        
        if (p == cp)
        {
            drawX += moveX;
            drawY += moveY;
        }
        
        with (o20_Hunter)
        {
            if (controller == p)
            {
                visible = true;
                x = drawX;
                y = drawY;
            }
        }
    }
    
    if (state == STATE_CARD_USE && selectorX[cp] != 7 && verify(card))
    {
        if (card.subCategory != CARD_SELECT_NONE)
        {
            drawX = (bSelectorX * DELTA_X) + LEFT_X;
            drawY = (bSelectorY * DELTA_Y) + TOP_Y;
            var objectFlicker = false;
            
            with (o20_Enemy)
            {
                if (isFlickering)
                    objectFlicker = true;
            }
            
            with (o20_Hunter)
            {
                if (isFlickering)
                    objectFlicker = true;
            }
            
            with (o20_Treasure)
            {
                if (isFlickering)
                    objectFlicker = true;
            }
            
            with (o20_BoardSelector)
            {
                visible = true;
                x = drawX;
                y = drawY;
                isFlickering = !objectFlicker;
            }
        }
    }
    else
    {
        with (o20_BoardSelector)
            visible = false;
    }
    
    var infoCard = -4;
    
    if ((state != STATE_BUY_SELECT || sSelectorY == -1) && verify(deck[cp][selectorX[cp]]))
        infoCard = deck[cp][selectorX[cp]];
    else if (verify(store[sSelectorY]))
        infoCard = store[sSelectorY];
    
    if (verify(infoCard))
    {
        draw_sprite(s20_CardInfo, infoCard.diagramSprite, 16, 120);
        
        if (infoCard.diagramSprite == 14)
        {
            draw_set_color(c_white);
            scrSetFont(font20);
            
            if (infoCard.descriptionSprite != -4)
            {
                draw_sprite(infoCard.descriptionSprite, 0, 16, 128);
                draw_text_ext(16, 152, "+ " + string(infoCard.description), 8, 80);
            }
            else
            {
                draw_text_ext(16, 128, string(infoCard.description), 8, 80);
            }
        }
        
        draw_set_color(c_black);
        draw_rectangle(16, 104, 16 + (8 * string_length(infoCard.displayName)), 119, false);
        draw_set_color(c_white);
        scrSetFont(fontTall);
        draw_text(16, 104, infoCard.displayName);
    }
    
    if (state != STATE_ENEMY_EVOLVE)
    {
        var textMessagePosP = textMessagePos;
        var helpMessage = scrMessageWrite(4);
        
        if (textMessagePosP != textMessagePos)
            textSoundBuffered = true;
        
        draw_set_color(c_white);
        scrSetFont(font20);
        
        if (msgInputs)
            scrDrawTextInput(CARD_LEFT_X, CARD_TOP_Y - 16, helpMessage, cp, 0, 0);
        else
            draw_text_ext(CARD_LEFT_X, CARD_TOP_Y - 16, string(helpMessage), 8, 192);
    }
    
    if (state == STATE_ENEMY_EVOLVE && subState == 4)
    {
        draw_sprite(s20_EvolveWindow, 0, 80, 32);
        draw_set_color(c_white);
        scrSetFont(fontTall);
        
        if (familyToEvolve == PURPLE)
            draw_set_color(global.palette[6]);
        else if (familyToEvolve == ORANGE)
            draw_set_color(global.palette[2]);
        else if (familyToEvolve == BLUE)
            draw_set_color(global.palette[13]);
        
        scrStringDrawExt(88, 40, "bugs_evolved", 0, 26, 0);
        scrSetFont(font20);
        draw_set_color(c_white);
        draw_text_ext(192, 64, string(evolveMessage), 16, 104);
    }
}

if (state == STATE_LEVEL_GEN)
{
    scrFillScreen(0);
    
    if (subState == 0)
    {
        draw_sprite(s20_EvolveWindow, 0, 80, 32);
        draw_set_color(c_white);
        scrSetFont(fontTall);
        
        if (metaCounter < 60)
        {
            scrStringDrawCenterAltExt(192, 56, "jobs_completed", string(job), 26, 4);
        }
        else
        {
            draw_text_ce(192, 56, scrStringManual("game_meta_message_20_2", 0), 4);
            draw_text_ce(192, 72, scrStringManual("game_meta_message_20_3", 0), 4);
        }
        
        scrSetFont(font20);
        draw_set_color(c_white);
        var strNextJob = scrStringLimit("start_next_job", 16);
        var strPractice = scrStringLimit("practice_run", 16);
        var xPos = scrQuantize((384 - max(string_width(strNextJob), string_width(strPractice))) / 2, 8);
        draw_text(xPos, 104, strNextJob);
        draw_text(xPos, 120, strPractice);
        
        if ((round(stateTimer / 8) % 2) == 0)
            draw_sprite(s20_Pointer, 0, xPos - 8, 104 + (16 * configY));
    }
    
    if (subState == 2)
    {
        scrFillScreen(0);
        draw_sprite(s20_EvolveWindow, 0, 80, 32);
        draw_set_color(c_white);
        scrSetFont(fontTall);
        scrStringDrawCenterAltExt(192, 56, "game_options", 0, 26, 4);
        scrSetFont(font20);
        draw_set_color(c_white);
        var kills = POINT_GOAL_2P;
        draw_set_color(global.palette[9]);
        scrStringDrawExt(152, 80, "kills_to_win", 0, 16, 0);
        
        for (var i = 0; i < 10; i++)
        {
            if (i >= kills)
                break;
            
            draw_sprite(s20_KillMeter, 1, 152 + (8 * i), 88);
        }
        
        for (var i = 10; i < 20; i++)
        {
            if (i >= kills)
                break;
            
            draw_sprite(s20_KillMeter, 1, 152 + (8 * (i - 10)), 96);
        }
        
        for (var i = 20; i < kills; i++)
            draw_sprite(s20_KillMeter, 1, 152 + (8 * (i - 20)), 104);
        
        draw_set_color(global.palette[14]);
        scrStringDrawExt(152, 120, "actions_per_turn", 0, 16, 0);
        var actionMax = ACTIONS_PER_TURN;
        
        for (var i = 1; i <= actionMax; i++)
            draw_sprite(s20_ActionMeter, 1, 144 + (8 * i), 128);
        
        draw_set_color(c_white);
        scrStringDraw(152, 144, "begin_match");
        
        if ((round(stateTimer / 8) % 2) == 0)
        {
            var pointY;
            
            if (configY == 0)
                pointY = 80;
            
            if (configY == 1)
                pointY = 120;
            
            if (configY == 2)
                pointY = 144;
            
            draw_sprite(s20_Pointer, 0, 136, pointY);
        }
    }
}

if (state == STATE_INTRO)
    draw_clear_alpha(c_black, 1);

if (state == STATE_GAME_OVER)
{
    if (subState == 4 || subState == 5)
    {
        if ((round(stateTimer / 8) % 2) == 0)
            draw_sprite(s20_Pointer, 0, CARD_LEFT_X + (continueX * 96), CARD_TOP_Y - 16);
    }
}

if (state == STATE_JOB_SELECTION)
{
    scrFillScreen(0);
    scrSetFont(global.fontTall);
    draw_set_color(c_white);
    draw_text_ce(192, 88, "< " + scrString("job") + " " + string(jobSel) + " >", 4);
}

if (state == STATE_SEED_SELECTION)
{
    scrFillScreen(0);
    scrFontDefault();
    draw_text_ce(192, 80, scrString("random_seed"), 2);
    scrSetFont(global.fontTall);
    
    for (var i = 0; i < 6; i++)
    {
        if (digitSel == i)
        {
            if ((floor(stateTimer / 12) % 2) == 0)
                draw_text(168 + (8 * i), 96, string(digit[i]));
        }
        else
        {
            draw_text(168 + (8 * i), 96, string(digit[i]));
        }
    }
}
