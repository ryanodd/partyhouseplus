var viewx = camera_get_view_x(view_get_camera(0));
var viewy = camera_get_view_y(view_get_camera(0));
scrSetFont(global.fontDefault);
draw_set_color(c_white);

if (state == STATE_GAME_SETUP)
{
    if (substate <= 1)
    {
        scrSetFont(global.fontTall);
        
        for (var i = 0; i < 3; i++)
        {
            if (portrait[i] == NUM_PORTRAITS)
            {
                draw_sprite(s14_PortraitHead, pHead[i], 32 + (80 * i), 16);
                draw_sprite(s14_PortraitEyes, pEyes[i], 32 + (80 * i), 16);
                draw_sprite(s14_PortraitMouth, pMouth[i], 32 + (80 * i), 16);
                draw_sprite(s14_PortraitNose, pNose[i], 32 + (80 * i), 16);
                draw_sprite(s14_PortraitHair, pHair[i], 32 + (80 * i), 16);
                draw_sprite(s14_PortraitBody, pBody[i], 32 + (80 * i), 16);
            }
            else
            {
                draw_sprite(s14_Portrait, portrait[i], 32 + (80 * i), 16);
            }
            
            scrDrawTextCentered(string(name[i]), 32 + (80 * i), 96, 8, 48);
            
            if (ai[i] == 0)
                scrDrawTextCentered(scrString("p" + string(i + 1)), 32 + (80 * i), 176, 8, 48);
            else
                scrDrawTextCentered(scrStringExt("ai", 0, 5, 0), 32 + (80 * i), 176, 8, 48);
        }
        
        if (roundsToWin == DEFAULT_NUM_ROUNDS && numHumanPlayers == 1 && hasGold)
        {
            draw_set_color(c_black);
            draw_rectangle(288, 23, 351, 31, false);
            draw_set_color(global.palette[26]);
            draw_line(287, 22, 351, 22);
            draw_set_color(c_white);
            scrSetFont(global.fontDefault);
            scrStringDrawExt(288, 8, "best_win", 0, 8, 0);
            scrDrawTextCentered("$" + string(highScore), 288, 24, 8, 64);
        }
        
        scrSetFont(global.fontTall);
        scrStringDrawExt(288, 72, "rounds", 0, 8, 0);
        
        if (roundsToWin == DEFAULT_NUM_ROUNDS)
            scrDrawTextCentered("-   -", 288, 96, 8, 64);
        
        scrDrawTextCentered(string(roundsToWin), 288, 96, 8, 64);
    }
    
    if (substate == 2)
    {
        draw_set_color(c_black);
        draw_rectangle(viewx, viewy, viewx + 384, viewy + 216, 0);
        scrSetFont(global.fontTall);
        draw_set_color(c_white);
        scrStringDrawCenter("generating_history", viewx, viewy + 80, 8, 384);
        draw_set_color(global.palette[9]);
        var barLength = round(192 * (stateTimer / (6 * NUM_FAKE_RACES)));
        draw_rectangle(viewx + 96, viewy + 104, viewx + 96 + barLength, viewy + 136, false);
        draw_set_color(c_white);
        draw_rectangle(viewx + 96, viewy + 104, viewx + 288, viewy + 136, true);
        scrSetFont(global.fontDefault);
        draw_set_color(c_white);
        scrDrawTextCentered(string(floor(stateTimer / 6)) + " / " + string(NUM_FAKE_RACES) + " " + scrString("races"), viewx, viewy + 120, 8, 384);
    }
    
    if (global.attractMode || global.cheatID == 2)
        scrFillScreen(0);
}

if (state == STATE_ROUND_SETUP)
{
    draw_set_color(c_black);
    draw_rectangle(viewx, viewy, viewx + 384, viewy + 216, 0);
}
else if (state == STATE_TURN_SETUP)
{
    draw_set_color(c_black);
    draw_rectangle(viewx, viewy, viewx + 384, viewy + 216, 0);
    
    if (currPlayer <= 2)
    {
        if (!ai[currPlayer] && numHumanPlayers > 1)
        {
            if (portrait[currPlayer] == NUM_PORTRAITS)
            {
                draw_sprite(s14_PortraitHead, pHead[currPlayer], viewx + 128 + 40, viewy + 32);
                draw_sprite(s14_PortraitEyes, pEyes[currPlayer], viewx + 128 + 40, viewy + 32);
                draw_sprite(s14_PortraitMouth, pMouth[currPlayer], viewx + 128 + 40, viewy + 32);
                draw_sprite(s14_PortraitNose, pNose[currPlayer], viewx + 128 + 40, viewy + 32);
                draw_sprite(s14_PortraitHair, pHair[currPlayer], viewx + 128 + 40, viewy + 32);
                draw_sprite(s14_PortraitBody, pBody[currPlayer], viewx + 128 + 40, viewy + 32);
            }
            else
            {
                draw_sprite(s14_Portrait, portrait[currPlayer], viewx + 168, viewy + 32);
            }
            
            draw_set_color(c_white);
            scrSetFont(global.fontTall);
            draw_text_centered(viewx + 192, viewy + 104, scrStringExt("whose_turn", name[currPlayer], 0, 4) + " (" + scrString("p" + string(currPlayer + 1)) + ")", 8);
            
            if (numHumanPlayers > 1)
            {
                scrSetFont(global.fontDefault);
                draw_set_color(c_white);
                scrStringDrawCenterAltExt(viewx + 192, viewy + 136, "look_away", 0, 0, 2);
                var pname = scrString("p" + string(currPlayer + 1));
                
                if (numPlayers == 3)
                    draw_text_ce(viewx + 192, viewy + 144, scrStringVal("give_controller", name[currPlayer]), 2);
            }
        }
    }
}
else if (state == STATE_TURN_AI)
{
    draw_set_color(c_black);
    draw_rectangle(viewx, viewy, viewx + 384, viewy + 216, 0);
    
    if (debugOn)
    {
        if (portrait[currPlayer] == NUM_PORTRAITS)
        {
            draw_sprite(s14_PortraitHead, pHead[currPlayer], viewx + 128 + 40, viewy + 32);
            draw_sprite(s14_PortraitEyes, pEyes[currPlayer], viewx + 128 + 40, viewy + 32);
            draw_sprite(s14_PortraitMouth, pMouth[currPlayer], viewx + 128 + 40, viewy + 32);
            draw_sprite(s14_PortraitNose, pNose[currPlayer], viewx + 128 + 40, viewy + 32);
            draw_sprite(s14_PortraitHair, pHair[currPlayer], viewx + 128 + 40, viewy + 32);
            draw_sprite(s14_PortraitBody, pBody[currPlayer], viewx + 128 + 40, viewy + 32);
        }
        else
        {
            draw_sprite(s14_Portrait, portrait[currPlayer], viewx + 128 + 40, viewy + 32);
        }
        
        scrSetFont(global.fontTall);
        draw_set_color(c_white);
        scrDrawTextCentered(string(name[currPlayer]) + "'S TURN", viewx, viewy + 104, 8, 384);
        scrSetFont(global.fontDefault);
        scrDrawTextCentered("BET ON: " + string(currQ[qBet[currPlayer]].name), viewx, viewy + 136, 8, 384);
        scrDrawTextCentered("BET AMT: " + string(bet[currPlayer]), viewx, viewy + 144, 8, 384);
        
        for (var j = 0; j < array_length(thugActions); j++)
        {
            if (thugActions[j][THUG_PLAYER] == currPlayer)
            {
                scrDrawTextCentered("THUG ACTION: " + NAME[thugActions[j][THUG_ACTION]], viewx, viewy + 152, 8, 384);
                scrDrawTextCentered("THUG ACTION: " + string(currQ[thugActions[j][THUG_QUIBBLE]].name), viewx, viewy + 160, 8, 384);
            }
        }
        
        scrDrawTextCentered("CASH GAP: " + string(cashGap[currPlayer]), viewx, viewy + 176, 8, 384);
    }
}
else if (state == STATE_TURN_MAIN)
{
    if (portrait[currPlayer] == NUM_PORTRAITS)
    {
        draw_sprite(s14_PortraitHead, pHead[currPlayer], 608, 24);
        draw_sprite(s14_PortraitEyes, pEyes[currPlayer], 608, 24);
        draw_sprite(s14_PortraitMouth, pMouth[currPlayer], 608, 24);
        draw_sprite(s14_PortraitNose, pNose[currPlayer], 608, 24);
        draw_sprite(s14_PortraitHair, pHair[currPlayer], 608, 24);
        draw_sprite(s14_PortraitBody, pBody[currPlayer], 608, 24);
    }
    else
    {
        draw_sprite(s14_Portrait, portrait[currPlayer], 608, 24);
    }
    
    var str;
    
    if (currRound < 10)
        str = "0" + string(currRound);
    else
        str = string(currRound);
    
    draw_text(viewx + 56, viewy + 4 + global.jpvoff, str);
    draw_text_centered(viewx + 184, viewy + 4 + global.jpvoff, scrStringExt("whose_turn", name[currPlayer], 0, 2), 8);
    draw_text_ce(712, 47 + global.jpvoff, "$" + string(cash[currPlayer]), 1);
    scrSetFont(global.fontTall);
    draw_text_ce(664, 104, "$" + string(bet[currPlayer]), 1);
    draw_set_color(global.palette[12]);
    scrSetFont(global.fontDefault);
    draw_text_ce(712, 79 + global.jpvoff, "+" + string(round(odds[qBet[currPlayer]] * bet[currPlayer])), 1);
    draw_set_color(c_white);
    
    if (!(bet[currPlayer] > 10))
        draw_sprite(s14_ButtonInactive, 0, 624, 121);
    
    if (!(bet[currPlayer] < scr14_GetCash(currPlayer) && bet[currPlayer] < maxBet))
        draw_sprite(s14_ButtonInactive, 1, 672, 121);
    
    if (!(bet[currPlayer] < scr14_GetCash(currPlayer) && bet[currPlayer] < maxBet))
        draw_sprite(s14_ButtonInactive, 2, 720, 121);
    
    scrSetFont(global.fontDefault);
    draw_text(712, 108, "/");
    
    if (currRound == roundsToWin || global.cheatID == 3)
        draw_sprite(s14_Infinity, 0, 720, 108);
    else
        draw_text(720, 108, string_format(maxBet, 4, 0));
    
    for (var i = 0; i < 3; i++)
    {
        draw_sprite(s14_QBodies, currQ[i].body, viewx, viewy + 16 + (68 * i));
        draw_sprite(s14_QNoses, currQ[i].nose, viewx, viewy + 16 + (68 * i));
        draw_sprite(s14_QFaces, currQ[i].face, viewx, viewy + 16 + (68 * i));
        draw_sprite(s14_QBops, currQ[i].bop, viewx, viewy + 16 + (68 * i));
        
        if (qBet[currPlayer] == i)
            draw_sprite(s14_QuibblePortraitSel, 0, viewx, viewy + 16 + (68 * i));
        else
            draw_sprite(s14_QuibblePortrait, 0, viewx, viewy + 16 + (68 * i));
        
        for (var j = 0; j < array_length(thugActions); j++)
        {
            if (thugActions[j][THUG_PLAYER] == currPlayer && thugActions[j][THUG_QUIBBLE] == i)
                draw_sprite(s14_ThugIcons, thugActions[j][THUG_ACTION], viewx, viewy + 16 + (68 * i));
        }
        
        scrSetFont(global.fontTall);
        draw_set_color(c_white);
        draw_text(viewx + 72, viewy + 20 + (68 * i), currQ[i].name);
        scrSetFont(global.fontDefault);
        draw_set_color(global.palette[2]);
        draw_set_color(global.palette[12]);
        
        if (odds[i] >= 10 || floor(odds[i]) == odds[i])
        {
            draw_text(viewx + 160, viewy + 24 + (68 * i), string_format(odds[i], 3, 0));
            draw_text(viewx + 184, viewy + 24 + (68 * i), ":1");
        }
        else
        {
            draw_text(viewx + 160, viewy + 24 + (68 * i), string_format(odds[i] * 2, 3, 0));
            draw_text(viewx + 184, viewy + 24 + (68 * i), ":2");
        }
        
        scrSetFont(global.fontDefault);
        draw_set_color(global.palette[8]);
        draw_text(viewx + 72, viewy + 32 + (68 * i) + 24, scrString("wins") + ": " + string(currQ[i].wins) + " / " + string(currQ[i].races));
        
        if (i == infoQuibble)
        {
            draw_set_color(global.palette[4]);
            draw_text_ext(viewx + 72, viewy + 32 + (68 * i) + 32, string(infoTextShort), 8, 240);
        }
        
        if (currQ[i].sponsor != -1)
        {
            draw_sprite(s14_SponsorBG, 0, viewx + 64, viewy + 32 + (68 * i) + 4);
            draw_set_color(c_white);
            
            if (currQ[i].sponsor == currPlayer)
                draw_text(viewx + 72, viewy + 32 + (68 * i) + 8, scrString("sponsor") + ": " + scrString("you"));
            else
                draw_text(viewx + 72, viewy + 32 + (68 * i) + 8, scrString("sponsor") + ": " + string(name[currQ[i].sponsor]));
        }
        
        if (debugOn)
        {
            draw_set_color(c_white);
            draw_text(viewx + 72, viewy + 32 + (68 * i) + 40, "S: " + string(currQ[i].qSpeed) + "  C: " + string(currQ[i].clumsy) + " B: " + string(numBets[i]) + " %: " + string(test[i]));
            
            if (i == rank[0])
                draw_text(viewx, viewy + 16 + (68 * i), "1ST ");
            
            if (i == rank[1])
                draw_text(viewx, viewy + 16 + (68 * i), "2ND ");
            
            if (i == rank[2])
                draw_text(viewx, viewy + 16 + (68 * i), "3RD ");
        }
    }
    
    if (stable[0] == -4 && stable[1] == -4)
    {
        draw_set_color(global.palette[2]);
        draw_rectangle(672, 176, 703, 207, false);
    }
    
    if ((stable[0] != -4 && stable[1] != -4) || numSponsees == 0)
    {
        draw_set_color(global.palette[2]);
        draw_rectangle(624, 176, 655, 207, false);
    }
}
else if (state == STATE_TURN_LOAN_SHARK)
{
    var str;
    
    if (currRound < 10)
        str = "0" + string(currRound);
    else
        str = string(currRound);
    
    draw_text(viewx + 56, viewy + 4, str);
    draw_text_centered(viewx + 184, viewy + 4, scrStringExt("whose_turn", name[currPlayer], 0, 2), 8);
    draw_text_bg_centered(viewx + 56, viewy + 142, scrStringEven("loan_shark", 4), 0, 8, 8, true);
    draw_text_ce(328, 271 + global.jpvoff, "$" + string(cash[currPlayer]), 1);
    
    if (debt[currPlayer] > 0)
    {
        draw_set_color(global.palette[9]);
        draw_text_ce(328, 303 + global.jpvoff, "$" + string(debt[currPlayer]), 1);
        draw_set_color(c_white);
    }
    else
    {
        draw_set_color(global.palette[22]);
        draw_rectangle(280, 280, 376, 312, 0);
        draw_set_color(c_white);
    }
    
    if (!loanActionTaken)
    {
        if (debt[currPlayer] > 0 && debt[currPlayer] <= scr14_GetCash(currPlayer))
            scrStringDrawWrap(136, 343, "pay_back", 8, 32);
        else
            scrStringDrawWrap(136, 343, "get_loan", 8, 32);
    }
    else
    {
        draw_set_color(global.palette[22]);
        draw_rectangle(128, 336, 208, 368, 0);
        draw_set_color(c_white);
    }
    
    if (sel == 0 && (debt[currPlayer] == 0 || debt[currPlayer] > scr14_GetCash(currPlayer)))
    {
        scrSetFont(global.fontTall);
        draw_set_color(global.palette[12]);
        draw_text_ce(168, 268, "$" + string(min(1000, maxBet)), 1);
        scrSetFont(global.fontDefault);
        draw_set_color(c_white);
    }
    else
    {
        draw_set_color(global.palette[22]);
        draw_rectangle(128, 248, 208, 288, 0);
        draw_set_color(c_white);
    }
    
    if (global.language == global.LANG_ENGLISH)
        draw_text(viewx + 24, (viewy + 216) - 36, scrMessageWrite(2));
    else
        draw_text_ext(viewx + 24, (viewy + 216) - 36 - 8, scrMessageWrite(2), 16, 336);
}
else if (state == STATE_TURN_THUG)
{
    var str;
    
    if (currRound < 10)
        str = "0" + string(currRound);
    else
        str = string(currRound);
    
    draw_text(viewx + 56, viewy + 4, str);
    draw_text_centered(viewx + 184, viewy + 4, scrStringExt("whose_turn", name[currPlayer], 0, 2), 8);
    draw_text_bg_centered(viewx + 56, viewy + 142, scrStringEven("thug", 4), 0, 8, 8, true);
    draw_text_ce(1096, 271 + global.jpvoff, "$" + string(cash[currPlayer]), 1);
    
    if (substate == 1)
    {
        if (sel != 3)
        {
            draw_text(904, 271 + global.jpvoff, string(thugActionName));
            draw_set_color(global.palette[9]);
            
            if (thugActionID == THUG_POISON && poolIndex >= (ds_list_size(generalPool) - 2))
                scrStringDraw(960, 271 + global.jpvoff, "unavailable");
            else
                draw_text(1000, 271 + global.jpvoff, "$" + string(thugActionCost));
            
            draw_set_color(c_white);
        }
        else
        {
            draw_set_color(global.palette[22]);
            draw_rectangle(896, 256, 1040, 288, 0);
            draw_set_color(c_white);
        }
        
        if (global.language == global.LANG_ENGLISH)
            draw_text(viewx + 24, (viewy + 216) - 36, scrMessageWrite(2));
        else
            draw_text_ext(viewx + 24, (viewy + 216) - 36 - 8, scrMessageWrite(2), 16, 336);
    }
    
    if (substate == 2)
    {
        scrDrawMenuBorder(viewx + 32, viewy + 32, 320, 144);
        draw_text_ext(viewx + 64, viewy + 48, scrMessageWrite(2), 16, 256);
        
        for (var i = 0; i < 3; i++)
        {
            draw_text(viewx + 80, viewy + 80 + (16 * i), string(i + 1) + ". " + currQ[i].name);
            
            if (qBet[currPlayer] == i)
            {
                var len = string_length(string(i + 1) + ". " + currQ[i].name);
                draw_sprite(s14_BetIcon, 0, viewx + 88 + (len * 8), viewy + 80 + (16 * i));
            }
        }
        
        scrStringDraw(viewx + 64 + 16, viewy + 64 + 32 + 48, "cancel");
    }
}
else if (state == STATE_TURN_INFO)
{
    var str;
    
    if (currRound < 10)
        str = "0" + string(currRound);
    else
        str = string(currRound);
    
    draw_text(viewx + 56, viewy + 4, str);
    draw_text_centered(viewx + 184, viewy + 4, scrStringExt("whose_turn", name[currPlayer], 0, 2), 8);
    draw_text_bg_centered(viewx + 56, viewy + 142, scrStringExt("infobot", 0, 10, 2), 0, 8, 8, true);
    draw_text_ce(712, 271 + global.jpvoff, "$" + string(cash[currPlayer]), 1);
    
    if (!infoActionTaken)
    {
        str = string_line_breaks(scrString("more_info"), 6, 2);
        draw_text_ce(720, 328, str[0], 2);
        draw_text_ce(720, 336, str[1], 2);
    }
    else
    {
        draw_set_color(global.palette[22]);
        draw_rectangle(688, 320, 752, 352, 0);
        draw_set_color(c_white);
    }
    
    if (substate == 1 && subsel == 0)
    {
        draw_set_color(global.palette[9]);
        draw_text_ce(712, 303 + global.jpvoff, "$" + string(INFO_COST), 1);
    }
    else
    {
        draw_set_color(global.palette[22]);
        draw_rectangle(672, 288, 752, 312, false);
    }
    
    draw_set_color(c_white);
    
    if (infoActionTaken)
        draw_set_color(global.palette[4]);
    
    draw_text_ext(528, 272, string(infoText), 8, 112);
    
    if (substate == 1)
    {
        draw_set_color(c_white);
        
        if (global.language == global.LANG_ENGLISH)
            draw_text(viewx + 24, (viewy + 216) - 36, scrMessageWrite(2));
        else
            draw_text_ext(viewx + 24, (viewy + 216) - 36 - 8, scrMessageWrite(2), 16, 336);
    }
    
    if (substate == 2)
    {
        scrDrawMenuBorder(viewx + 32, viewy + 32, 320, 144);
        draw_set_color(c_white);
        draw_text_ext(viewx + 64, viewy + 48, scrMessageWrite(2), 16, 256);
        
        for (var i = 0; i < 3; i++)
        {
            draw_text(viewx + 64 + 16, viewy + 64 + 16 + (16 * i), string(i + 1) + ". " + currQ[i].name);
            
            if (qBet[currPlayer] == i)
            {
                var len = string_length(string(i + 1) + ". " + currQ[i].name);
                draw_sprite(s14_BetIcon, 0, viewx + 88 + (len * 8), viewy + 80 + (16 * i));
            }
        }
        
        scrStringDraw(viewx + 64 + 16, viewy + 64 + 32 + 48, "cancel");
    }
}
else if (state == STATE_TURN_SPONSOR)
{
    var str;
    
    if (currRound < 10)
        str = "0" + string(currRound);
    else
        str = string(currRound);
    
    draw_text(viewx + 56, viewy + 4, str);
    draw_text_centered(viewx + 184, viewy + 4, scrStringExt("whose_turn", name[currPlayer], 0, 2), 8);
    draw_text_bg_centered(viewx + 56, viewy + 142, scrStringExt("breeder", 0, 10, 2), 0, 8, 8, true);
    draw_text_ce(1480, 271 + global.jpvoff, "$" + string(cash[currPlayer]), 1);
    
    if (sel != 3)
    {
        if (sponsee[sel] != -4)
        {
            draw_set_color(c_white);
            draw_text(1288, 271 + global.jpvoff, string(sponsee[sel].name));
            draw_set_color(global.palette[9]);
            draw_text(1384, 271 + global.jpvoff, "$" + string(sponseeCost[sel]));
        }
    }
    else
    {
        draw_set_color(global.palette[22]);
        draw_rectangle(1280, 256, 1424, 303, 0);
        draw_set_color(c_white);
    }
    
    if (!sponsorActionTaken)
    {
        for (var i = 0; i < 3; i++)
        {
            if (sponsee[i] != -4)
            {
                var qSprite = s14_qRun;
                
                if (sponsee[i].body == BODY_BLUE)
                    qSprite = s14_qRunBlueBody;
                
                if (sponsee[i].body == BODY_YELLOW)
                    qSprite = s14_qRunYellowBody;
                
                if (sponsee[i].body == BODY_WHITE)
                    qSprite = s14_qRunWhiteBody;
                
                draw_sprite(qSprite, 0, 1304 + (64 * i), 336);
                
                if (sponsee[i].nose == NOSE_PURPLE)
                    draw_sprite(s14_qRunPurpleNose, 0, 1304 + (64 * i), 336);
                
                if (sponsee[i].nose == NOSE_YELLOW)
                    draw_sprite(s14_qRunYellowNose, 0, 1304 + (64 * i), 336);
            }
        }
    }
    else
    {
        draw_set_color(global.palette[22]);
        draw_rectangle(1280, 304, 1456, 368, false);
    }
    
    draw_set_color(c_white);
    
    if (global.language == global.LANG_ENGLISH)
        draw_text(viewx + 24, viewy + 180, scrMessageWrite(2));
    else
        draw_text_ext(viewx + 24, (viewy + 180) - 8, scrMessageWrite(2), 16, 336);
}
else if (state == STATE_TURN_STABLE)
{
    var str;
    
    if (currRound < 10)
        str = "0" + string(currRound);
    else
        str = string(currRound);
    
    draw_text(viewx + 56, viewy + 4, str);
    draw_text_centered(viewx + 184, viewy + 4, scrStringExt("whose_turn", name[currPlayer], 0, 2), 8);
    draw_text_bg_centered(viewx + 56, viewy + 142, scrStringExt("trainer", 0, 10, 2), 0, 8, 8, true);
    draw_text_ce(1864, 271 + global.jpvoff, "$" + string(cash[currPlayer]), 1);
    
    if (sel == 0 && !stable[1 - subsel].trained)
    {
        draw_set_color(global.palette[9]);
        draw_text_ce(1864, 303 + global.jpvoff, "$" + string(trainCost), 1);
    }
    else
    {
        draw_set_color(global.palette[22]);
        draw_rectangle(1824, 288, 1904, 320, false);
    }
    
    for (var i = 1; i >= 0; i--)
    {
        if (stable[i] != -4)
        {
            var qSprite = s14_qRun;
            
            if (stable[i].body == BODY_BLUE)
                qSprite = s14_qRunBlueBody;
            
            if (stable[i].body == BODY_YELLOW)
                qSprite = s14_qRunYellowBody;
            
            if (stable[i].body == BODY_WHITE)
                qSprite = s14_qRunWhiteBody;
            
            var animFrame = floor(timer * (stable[i].qSpeed + trainDelta[i]) * 0.002) % 4;
            
            if (!stable[i].trained)
                animFrame = 0;
            
            draw_sprite(qSprite, animFrame, 1688, 328 - (40 * i));
            
            if (stable[i].nose == NOSE_PURPLE)
                draw_sprite(s14_qRunPurpleNose, animFrame, 1688, 328 - (40 * i));
            
            if (stable[i].nose == NOSE_YELLOW)
                draw_sprite(s14_qRunYellowNose, animFrame, 1688, 328 - (40 * i));
            
            draw_set_color(c_white);
            draw_text(1704, 320 - (40 * i), string(stable[i].name));
            draw_set_color(global.palette[2]);
            draw_text(1704, 328 - (40 * i), scrString("speed") + ": " + string(stable[i].qSpeed));
            var cs;
            
            if (stable[i].clumsy > 8)
                cs = scrString("very_clumsy");
            else if (stable[i].clumsy > 6)
                cs = scrString("clumsy");
            else if (stable[i].clumsy > 4)
                cs = "";
            else if (stable[i].clumsy > 2)
                cs = scrString("steady");
            else
                cs = scrString("very_steady");
            
            draw_set_color(global.palette[4]);
            draw_text(1704, 336 - (40 * i), cs);
        }
    }
    
    draw_set_color(c_white);
    
    if (global.language == global.LANG_ENGLISH)
        draw_text(viewx + 24, viewy + 180, scrMessageWrite(2));
    else
        draw_text_ext(viewx + 24, (viewy + 180) - 8, scrMessageWrite(2), 16, 336);
}
else if (state == STATE_RACE_NEWS || state == STATE_GAME_END)
{
    if (newsSprite)
    {
        if (newsSprite == 100)
        {
            draw_sprite(s14_QBodies, currQ[newsImage].body, 1024, 32);
            draw_sprite(s14_QNoses, currQ[newsImage].nose, 1024, 32);
            draw_sprite(s14_QFaces, currQ[newsImage].face, 1024, 32);
            draw_sprite(s14_QBops, currQ[newsImage].bop, 1024, 32);
        }
        else if (newsSprite == s14_Portrait)
        {
            if (newsImage == NUM_PORTRAITS)
            {
                draw_sprite(s14_PortraitHead, pHead[newsPlayer], 1032, 32);
                draw_sprite(s14_PortraitEyes, pEyes[newsPlayer], 1032, 32);
                draw_sprite(s14_PortraitMouth, pMouth[newsPlayer], 1032, 32);
                draw_sprite(s14_PortraitNose, pNose[newsPlayer], 1032, 32);
                draw_sprite(s14_PortraitHair, pHair[newsPlayer], 1032, 32);
                draw_sprite(s14_PortraitBody, pBody[newsPlayer], 1032, 32);
            }
            else
            {
                draw_sprite(newsSprite, newsImage, 1032, 32);
            }
            
            if (newsPlayer != -1)
            {
                if (!ai[newsPlayer])
                    scrStringDraw(1072, 88, "p" + string(newsPlayer + 1));
            }
        }
        else
        {
            draw_sprite(newsSprite, newsImage, 1024, 32);
        }
    }
    
    if (substate >= 2 && substate <= 3)
    {
        scrSetFont(global.fontTall);
        
        if (scrTransitionDone())
            draw_text_ext(792, 152, scrMessageWrite(2), 24, newsWidth);
    }
    else if (substate >= 4)
    {
        scrSetFont(global.fontTall);
        draw_text_ext(792, 152, newsHeadline, 24, newsWidth);
        scrSetFont(global.fontDefault);
        
        if (scrTransitionDone())
            draw_text_ext(792, 180, scrMessageWrite(2), 12, newsWidth);
    }
}
else if (state == STATE_RACE)
{
    for (var i = 0; i < 3; i++)
    {
        if (portrait[i] == NUM_PORTRAITS)
        {
            draw_sprite_part(s14_PortraitHead, pHead[i], 0, 0, 48, 48, viewx + (128 * i), viewy);
            draw_sprite_part(s14_PortraitEyes, pEyes[i], 0, 0, 48, 48, viewx + (128 * i), viewy);
            draw_sprite_part(s14_PortraitMouth, pMouth[i], 0, 0, 48, 48, viewx + (128 * i), viewy);
            draw_sprite_part(s14_PortraitNose, pNose[i], 0, 0, 48, 48, viewx + (128 * i), viewy);
            draw_sprite_part(s14_PortraitHair, pHair[i], 0, 0, 48, 48, viewx + (128 * i), viewy);
            draw_sprite_part(s14_PortraitBody, pBody[i], 0, 0, 48, 48, viewx + (128 * i), viewy);
        }
        else
        {
            draw_sprite_part(s14_Portrait, portrait[i], 0, 0, 48, 48, viewx + (128 * i), viewy);
        }
        
        draw_text(viewx + 56 + (128 * i), viewy + 24, currQ[qBet[i]].name);
        draw_text(viewx + 56 + (128 * i), viewy + 40, "$" + string(bet[i]));
    }
    
    if (global.cheatID == 2)
    {
        draw_set_color(c_black);
        draw_rectangle(viewx, viewy, viewx + 384, viewy + 47, false);
        draw_set_color(c_white);
        scrStringDrawCE(viewx + 192, viewy + 16, "spectator_mode", 4);
    }
    
    if (substate >= 1 && substate <= 3 && scrTransitionDone())
    {
        draw_set_colour(c_black);
        draw_rectangle(camera_get_view_x(view_get_camera(0)) + 144, camera_get_view_y(view_get_camera(0)) + 80, camera_get_view_x(view_get_camera(0)) + 168 + 72, camera_get_view_y(view_get_camera(0)) + 80 + 48, false);
        draw_set_colour(c_white);
        scrSetFont(global.fontTall);
        
        if (substate == 1)
            scrStringDrawCE(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 96, "ready", 4);
        
        if (substate == 2)
            scrStringDrawCE(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 96, "set", 4);
        
        if (substate == 3)
            scrStringDrawCE(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 96, "race", 4);
    }
    
    for (var i = 0; i < 3; i++)
    {
        if (substate <= 2)
        {
            scrSetFont(global.fontTall);
            draw_text(camera_get_view_x(view_get_camera(0)) + 48, camera_get_view_y(view_get_camera(0)) + 24 + 64 + (48 * i), string(currQ[i].name));
            
            if (global.cheatID != 2)
            {
                var xpos = viewx + 48;
                var _jpImg = 0;
                
                if (global.language == global.LANG_JAPANESE)
                    _jpImg = 6;
                
                for (var j = 0; j < 3; j++)
                {
                    if (qBet[j] == i)
                    {
                        if (!ai[j])
                            draw_sprite(s14_BetIcon, j + 1 + _jpImg, xpos, viewy + 104 + (48 * i));
                        else
                            draw_sprite(s14_BetIcon, 4 + _jpImg, xpos, viewy + 104 + (48 * i));
                        
                        xpos += 24;
                    }
                }
            }
        }
        
        if (substate == 5)
        {
            scrSetFont(global.fontTall);
            draw_text(camera_get_view_x(view_get_camera(0)) + 8, camera_get_view_y(view_get_camera(0)) + 24 + 64 + (48 * i), string(currQ[i].name));
            
            if (global.cheatID != 2)
            {
                var xpos = viewx + 8;
                var _jpImg = 0;
                
                if (global.language == global.LANG_JAPANESE)
                    _jpImg = 6;
                
                for (var j = 0; j < 3; j++)
                {
                    if (qBet[j] == i)
                    {
                        if (!ai[j])
                            draw_sprite(s14_BetIcon, j + 1 + _jpImg, xpos, viewy + 104 + (48 * i));
                        else
                            draw_sprite(s14_BetIcon, 4 + _jpImg, xpos, viewy + 104 + (48 * i));
                        
                        xpos += 24;
                    }
                }
            }
        }
    }
    
    if (substate == 6)
    {
        var strWinner;
        
        if (winner != -1)
            strWinner = scrStringVal("who_wins", currQ[winner].name);
        else
            strWinner = scrString("no_winner");
        
        scrSetFont(global.fontTall);
        
        if ((floor(timer / 8) % 2) == 0)
            draw_text_ce(viewx + 192, viewy + 100, strWinner, 4);
    }
}
else if (state == STATE_RACE_RESULTS)
{
    for (var i = 0; i < 3; i++)
    {
        if (portrait[i] == NUM_PORTRAITS)
        {
            draw_sprite(s14_PortraitHead, pHead[i], viewx + 60 + (108 * i), viewy + 24);
            draw_sprite(s14_PortraitEyes, pEyes[i], viewx + 60 + (108 * i), viewy + 24);
            draw_sprite(s14_PortraitMouth, pMouth[i], viewx + 60 + (108 * i), viewy + 24);
            draw_sprite(s14_PortraitNose, pNose[i], viewx + 60 + (108 * i), viewy + 24);
            draw_sprite(s14_PortraitHair, pHair[i], viewx + 60 + (108 * i), viewy + 24);
            draw_sprite(s14_PortraitBody, pBody[i], viewx + 60 + (108 * i), viewy + 24);
        }
        else
        {
            draw_sprite(s14_Portrait, portrait[i], viewx + 60 + (108 * i), viewy + 24);
        }
        
        scrSetFont(global.fontDefault);
        draw_set_color(c_white);
        scrDrawTextCentered(string(name[i]), viewx + 60 + (108 * i), viewy + 96, 8, 48);
        scrSetFont(global.fontTall);
        draw_set_color(c_white);
        scrDrawTextCentered("$" + string(cash[i]), viewx + 60 + (108 * i), viewy + 120, 8, 48);
        scrSetFont(global.fontDefault);
        
        if (result[i] > 0)
        {
            draw_set_color(global.palette[12]);
            scrDrawTextCentered("+" + string(abs(result[i])), viewx + 60 + (108 * i), viewy + 152, 8, 48);
        }
        else
        {
            draw_set_color(global.palette[9]);
            scrDrawTextCentered("-" + string(abs(result[i])), viewx + 60 + (108 * i), viewy + 152, 8, 48);
        }
        
        if (winner != -1)
        {
            if (currQ[winner].sponsor == i)
            {
                if ((floor(timer / 12) % 2) == 0)
                {
                    draw_set_color(c_white);
                    scrStringDrawCenterExt("sponsor", viewx + 60 + (108 * i), viewy + 176, 8, 48, 0, 0, 4);
                    draw_set_color(global.palette[12]);
                    scrDrawTextCentered("+" + string(sponsorBonus), viewx + 60 + (108 * i), viewy + 184, 8, 48);
                }
            }
        }
    }
}
else if (state == STATE_GAME_RESULTS && substate > 0 && substate < 7)
{
    if (substate == 3 || substate == 4)
        draw_set_color(global.palette[12]);
    
    if (substate == 2 || substate == 5)
        draw_set_color(global.palette[9]);
    
    scrSetFont(global.fontTall);
    draw_text_ce(viewx + 192, viewy + 16, string(calcMessage), 2);
    
    for (var i = 0; i < 3; i++)
    {
        var xShift = round((268 * cash[i]) / cashMax);
        
        if (xShift < 0)
            xShift = 0;
        
        draw_set_color(global.palette[9]);
        draw_rectangle(viewx, viewy + 40 + (56 * i), viewx + 60 + 48 + xShift, viewy + 40 + 48 + (56 * i), false);
        
        if (portrait[i] == NUM_PORTRAITS)
        {
            draw_sprite_part(s14_PortraitHead, pHead[i], 0, 0, 48, 48, viewx + 60 + xShift, viewy + 40 + (56 * i));
            draw_sprite_part(s14_PortraitEyes, pEyes[i], 0, 0, 48, 48, viewx + 60 + xShift, viewy + 40 + (56 * i));
            draw_sprite_part(s14_PortraitMouth, pMouth[i], 0, 0, 48, 48, viewx + 60 + xShift, viewy + 40 + (56 * i));
            draw_sprite_part(s14_PortraitNose, pNose[i], 0, 0, 48, 48, viewx + 60 + xShift, viewy + 40 + (56 * i));
            draw_sprite_part(s14_PortraitHair, pHair[i], 0, 0, 48, 48, viewx + 60 + xShift, viewy + 40 + (56 * i));
            draw_sprite_part(s14_PortraitBody, pBody[i], 0, 0, 48, 48, viewx + 60 + xShift, viewy + 40 + (56 * i));
        }
        else
        {
            draw_sprite_part(s14_Portrait, portrait[i], 0, 0, 48, 48, viewx + 60 + xShift, viewy + 40 + (56 * i));
        }
        
        scrSetFont(global.fontDefault);
        draw_set_color(c_white);
        draw_text(viewx + 8, viewy + 40 + (56 * i) + 12, string(name[i]));
        scrSetFont(global.fontTall);
        
        if (cash[i] < 0)
        {
            draw_set_color(global.palette[9]);
            draw_text(viewx + 8, viewy + 40 + (56 * i) + 28, "-$" + string(abs(cash[i])));
        }
        else
        {
            draw_set_color(c_white);
            draw_text(viewx + 8, viewy + 40 + (56 * i) + 28, "$" + string(abs(cash[i])));
        }
    }
}
else if (state == STATE_GAME_RESULTS && substate >= 8)
{
    draw_set_color(global.palette[31]);
    draw_rectangle(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), camera_get_view_x(view_get_camera(0)) + 384, camera_get_view_y(view_get_camera(0)) + 216, false);
}
else if (state == STATE_RACE_LOOK_AT_SCREEN)
{
    draw_set_color(c_black);
    draw_rectangle(viewx, viewy, viewx + 384, viewy + 216, 0);
    scrSetFont(global.fontTall);
    draw_set_color(c_white);
    scrStringDrawCenterAltExt(viewx + 192, viewy + 88, "get_ready", 0, 0, 2);
    scrSetFont(global.fontDefault);
    scrStringDrawCenterAltExt(viewx + 192, viewy + 120, "all_players_look", 0, 0, 2);
}
