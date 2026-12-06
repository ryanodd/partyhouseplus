if (state == STATE_MODE_SELECT)
{
    draw_clear_alpha(c_black, 1);
    scrSetFont(global.fontGradient);
    draw_set_color(c_white);
    scrStringDrawCenterExt("play_mode", 0, 72, 8, 384, 0, 0, 4);
    scrSetFont(global.fontDefault);
    
    if (titleY == 0 && subState != 2)
        draw_set_color(c_white);
    else if (titleY == 0 && flicker4)
        draw_set_color(global.palette[2]);
    else if (titleY == 0)
        draw_set_color(c_black);
    else
        draw_set_color(global.palette[16]);
    
    if (numPlayers == 1)
        scrStringDrawCenterExt("tournament", 0, 104, 8, 384, 0, 0, 4);
    else
        scrStringDrawCenterExt("exhibition", 0, 104, 8, 384, 0, 0, 4);
    
    if (titleY == 1 && subState != 2)
        draw_set_color(c_white);
    else if (titleY == 1 && flicker4)
        draw_set_color(global.palette[2]);
    else if (titleY == 1)
        draw_set_color(c_black);
    else
        draw_set_color(global.palette[16]);
    
    scrStringDrawCenterExt("draft_battle", 0, 120, 8, 384, 0, 0, 4);
}

if (state == STATE_CHAR_SELECT)
{
    draw_clear_alpha(c_black, 1);
    var block = 1;
    
    for (var i = 0; i < 384; i += 16)
    {
        for (var j = 0; j < 112; j += 16)
        {
            if (((i * j) % 12) == 0)
                block++;
            
            if (block == 4)
                block = 1;
            
            if (i >= 192 && numPlayers == 2)
                draw_sprite(s42_WallInterface, block + 3, i, j);
            else
                draw_sprite(s42_WallInterface, block, i, j);
        }
    }
    
    draw_set_color(c_black);
    draw_rectangle(16, 16, 79, 95, 0);
    var altTemp;
    
    if (selected[1] && !alt[1] && char[0] == char[1])
        altTemp = true;
    else
        altTemp = alt[0];
    
    if (!randSelect[0])
        draw_sprite(s42_Portraits, (char[0] * 2) + altTemp, 24, 24);
    else
        draw_sprite(s42_Portraits, 16, 24, 24);
    
    if (numPlayers == 1)
    {
        if (charWonRing[char[0]])
            draw_sprite(s42_Star, 0, 16, 16);
        
        if (charWon[char[0]])
            draw_sprite(s42_Star, 1, 24, 16);
    }
    
    draw_set_color(c_black);
    draw_rectangle(96, 16, 175, 95, 0);
    draw_set_color(c_white);
    scrSetFont(global.fontGradient);
    
    if (!randSelect[0])
    {
        scrStringDrawCenterExt(charName[char[0]], 104, 24, 8, 64, 0, 8, 4);
        scrSetFont(global.fontDefault);
        draw_set_color(global.palette[2]);
        scrStringDrawCenterExt("movement", 104, 48, 8, 64, 0, 8, 4);
        draw_set_color(c_white);
        scrStringDrawCenterExt(charMovementName[char[0]], 104, 56, 8, 64, 0, 8, 4);
        draw_set_color(global.palette[2]);
        scrStringDrawCenterExt("weapon", 104, 72, 8, 64, 0, 8, 4);
        draw_set_color(c_white);
        scrStringDrawCenterExt(charWeaponName[char[0]], 104, 80, 8, 64, 0, 8, 4);
    }
    else
    {
        scrStringDrawCenterExt("random", 104, 24, 8, 64, 0, 8, 4);
    }
    
    if (numPlayers == 2)
    {
        draw_set_color(c_black);
        draw_rectangle(304, 16, 367, 95, 0);
        
        if (selected[0] && !alt[0] && char[0] == char[1])
            altTemp = true;
        else if (!selected[0] && !selected[1] && char[0] == char[1])
            altTemp = true;
        else
            altTemp = alt[1];
        
        if (!randSelect[1])
            draw_sprite_ext(s42_Portraits, (char[1] * 2) + altTemp, 360, 24, -1, 1, 0, c_white, 1);
        else
            draw_sprite_ext(s42_Portraits, 16, 312, 24, 1, 1, 0, c_white, 1);
        
        draw_set_color(c_black);
        draw_rectangle(208, 16, 287, 95, 0);
        scrSetFont(global.fontGradient);
        draw_set_color(c_white);
        
        if (!randSelect[1])
        {
            scrStringDrawCenterExt(charName[char[1]], 216, 24, 8, 64, 0, 8, 4);
            scrSetFont(global.fontDefault);
            draw_set_color(global.palette[2]);
            scrStringDrawCenterExt("movement", 216, 48, 8, 64, 0, 8, 4);
            draw_set_color(c_white);
            scrStringDrawCenterExt(charMovementName[char[1]], 216, 56, 8, 64, 0, 8, 4);
            draw_set_color(global.palette[2]);
            scrStringDrawCenterExt("weapon", 216, 72, 8, 64, 0, 8, 4);
            draw_set_color(c_white);
            scrStringDrawCenterExt(charWeaponName[char[1]], 216, 80, 8, 64, 0, 8, 4);
        }
        else
        {
            scrStringDrawCenterExt("random", 216, 24, 8, 64, 0, 8, 4);
        }
    }
    
    draw_set_color(colorList[colorIndex]);
    scrSetFont(global.fontDefault);
    draw_text_ce(192, 128, scrString("choose_instruction"), 3);
    
    if (numPlayers == 1)
    {
        draw_set_color(c_black);
        draw_rectangle(208, 16, 367, 95, 0);
        scrFontDefault();
        draw_set_color(global.palette[16]);
        scrDrawTextInput(216, 24, "[2]:", 0, 0, false);
        scrDrawTextInput(216, 40, "[1]:", 0, 0, false);
        scrDrawTextInput(216, 48, "[U][1]:", 0, 0, false);
        scrDrawTextInput(216, 64, "[D][1]:", 0, 0, false);
        scrDrawTextInput(216, 80, "[D]:", 0, 0, false);
        scrStringDraw(264, 24, "controls_movement");
        scrStringDraw(264, 40, "controls_weapon");
        scrStringDraw(264, 48, "controls_weapon_alt");
        scrStringDraw(264, 64, "controls_melee_attack");
        scrStringDraw(264, 80, "controls_block");
    }
    
    for (var i = 0; i < 8; i++)
    {
        if (i == char[0])
        {
            if (!selected[0])
                draw_sprite(charSprite[i], flicker8, 56 + (i * 40), 168);
            else
                draw_sprite(charSprite[i], 0, 56 + (i * 40), 168);
        }
        else if (i == char[1] && numPlayers == 2)
        {
            if (!selected[1])
                draw_sprite(charSprite[i], flicker8, 56 + (i * 40), 168);
            else
                draw_sprite(charSprite[i], 0, 56 + (i * 40), 168);
        }
        else
        {
            scrSpriteColored(charSprite[i], 0, 56 + (i * 40), 168, 1, 1, global.palette[26]);
        }
    }
    
    if (subState >= 2)
    {
        if (numPlayers == 1)
        {
            draw_sprite(s42_Selector, 0, 56 + (char[0] * 40), 192);
            draw_set_color(global.palette[9]);
            
            if (!selected[0])
                draw_text(48 + (char[0] * 40), 200, scrString("p1"));
        }
        else if (numPlayers == 2)
        {
            if (char[0] == char[1])
            {
                if (flicker8)
                {
                    draw_sprite(s42_Selector, 1, 56 + (char[1] * 40), 192);
                    draw_set_color(global.palette[13]);
                    
                    if (!selected[1])
                        draw_text(48 + (char[1] * 40), 200, scrString("p2"));
                }
                else
                {
                    draw_sprite(s42_Selector, 0, 56 + (char[0] * 40), 192);
                    draw_set_color(global.palette[9]);
                    
                    if (!selected[0])
                        draw_text(48 + (char[0] * 40), 200, scrString("p1"));
                }
            }
            else
            {
                draw_sprite(s42_Selector, 0, 56 + (char[0] * 40), 192);
                draw_set_color(global.palette[9]);
                
                if (!selected[0])
                    draw_text(48 + (char[0] * 40), 200, scrString("p1"));
                
                draw_sprite(s42_Selector, 1, 56 + (char[1] * 40), 192);
                draw_set_color(global.palette[13]);
                
                if (!selected[1])
                    draw_text(48 + (char[1] * 40), 200, scrString("p2"));
            }
        }
    }
}

if (state == STATE_LEVEL_INTRO)
{
    draw_clear_alpha(c_black, 1);
    draw_sprite(s42_Portraits, (char[0] * 2) + alt[0], portraitX[0], 24);
    draw_sprite_ext(s42_Portraits, (char[1] * 2) + alt[1], portraitX[1], 24, -1, 1, 0, c_white, 1);
    
    if (NUM_FIGHTERS == 3)
        draw_sprite_ext(s42_Portraits, (char[2] * 2) + alt[2], portraitX[1] + 64, 24, -1, 1, 0, c_white, 1);
    
    if (subState == 2)
    {
        draw_set_color(c_white);
        scrSetFont(global.fontGradient);
        draw_set_color(c_white);
        scrSetFont(global.fontGradient);
        scrStringDrawCenterExt(charName[char0], 112, 120, 8, 64, 0, 8, 4);
        
        if (NUM_FIGHTERS == 3)
            draw_text(224, 120, scrString(charName[char1]) + " & " + scrString(charName[char2]));
        else
            scrStringDrawCenterExt(charName[char1], 208, 120, 8, 64, 0, 8, 3);
        
        scrStringDrawCenterExt("vs", 0, 120, 8, 384, 0, 4, 4);
        draw_set_color(global.palette[8]);
        scrSetFont(global.fontDefault);
        
        if (numPlayers == 1)
            scrStringDrawCenterExt("level_x", 0, 184, 8, 384, match, 0, 4);
    }
}

if (state == STATE_LEVEL_GEN)
    draw_clear_alpha(c_black, 1);

if (state == STATE_PLAY || state == STATE_MATCH_OVER || state == STATE_READY_SET)
{
    scrSetFont(global.fontDefault);
    draw_set_color(global.palette[9]);
    scrStringDrawExt(8, 200, charName[char0], 0, 8, 0);
    draw_set_color(global.palette[13]);
    var tempName = scrStringExt(charName[char1], 0, 8, 0);
    draw_text(376 - (8 * string_length(tempName)), 200, tempName);
    
    if (objective == OBJECTIVE_KO)
    {
        for (var i = 0; i < maxHP[0]; i++)
            draw_sprite(s42_Health, 2, 80 + (16 * i), 200);
        
        for (var i = 0; i < maxHP[1]; i++)
            draw_sprite(s42_Health, 3, 288 - (16 * i), 200);
        
        if (verify(fighter[0]))
        {
            if (!fighter[0].hurt)
            {
                for (var i = 0; i < fighter[0].hp; i++)
                    draw_sprite(s42_Health, 0, 80 + (16 * i), 200);
            }
            else
            {
                for (var i = 0; i < (fighter[0].hp + flicker8); i++)
                    draw_sprite(s42_Health, 0, 80 + (16 * i), 200);
            }
        }
        
        if (verify(fighter[1]))
        {
            if (!fighter[1].hurt)
            {
                for (var i = 0; i < fighter[1].hp; i++)
                    draw_sprite(s42_Health, 1, 288 - (16 * i), 200);
            }
            else
            {
                for (var i = 0; i < (fighter[1].hp + flicker8); i++)
                    draw_sprite(s42_Health, 1, 288 - (16 * i), 200);
            }
        }
    }
    
    if (objective == OBJECTIVE_KO && mode == MODE_DRAFT)
    {
        if (teamIndex[0] < 3)
            draw_sprite(s42_Health, 4 + (2 * teamIndex[0]), 152, 200);
        else
            draw_sprite(s42_Health, 8, 152, 200);
        
        if (teamIndex[1] < 3)
            draw_sprite(s42_Health, 4 + (2 * teamIndex[1]) + 1, 216, 200);
        else
            draw_sprite(s42_Health, 9, 216, 200);
    }
    
    if (objective == OBJECTIVE_RING)
    {
        for (var i = 0; i < ringsRequired; i++)
            draw_sprite(s42_RingCount, 2, 84 + (16 * i), 200);
        
        for (var i = 0; i < ringsRequired; i++)
            draw_sprite(s42_RingCount, 3, 284 - (16 * i), 200);
        
        if (verify(fighter[0]))
        {
            if (!fighter[0].justGotRing)
            {
                for (var i = 0; i < fighter[0].rings; i++)
                    draw_sprite(s42_RingCount, 0, 84 + (16 * i), 200);
            }
            else
            {
                for (var i = 0; i < (fighter[0].rings - flicker8); i++)
                    draw_sprite(s42_RingCount, 0, 84 + (16 * i), 200);
            }
        }
        
        if (verify(fighter[1]))
        {
            if (!fighter[1].justGotRing)
            {
                for (var i = 0; i < fighter[1].rings; i++)
                    draw_sprite(s42_RingCount, 1, 284 - (16 * i), 200);
            }
            else
            {
                for (var i = 0; i < (fighter[1].rings - flicker8); i++)
                    draw_sprite(s42_RingCount, 1, 284 - (16 * i), 200);
            }
        }
    }
    
    for (var p = 0; p < 2; p++)
    {
        if (flicker8 && !global.attractMode && (numPlayers == 2 || p == 0))
        {
            with (o42_SpawnPlayer)
            {
                if (fightID == p)
                    draw_sprite_ext(s42_Selector, p, x, y - 24, 1, -1, 0, c_white, 1);
            }
        }
    }
    
    var timerString;
    
    if (matchTimerFormatted < 10)
    {
        if (objective == OBJECTIVE_KO)
            draw_set_color(colorList[colorIndex]);
        else
            draw_set_color(c_white);
        
        timerString = "0" + string(matchTimerFormatted);
    }
    else
    {
        draw_set_color(c_white);
        timerString = string(matchTimerFormatted);
    }
    
    draw_text(184, 200, timerString);
    
    if (objective == OBJECTIVE_KO)
    {
        if (matchTimerFormatted <= 5 && matchTimerFormatted >= 1 && flicker8)
        {
            draw_set_color(c_white);
            scrSetFont(global.fontGradient);
            scrDrawTextCentered(timerString, 0, 96, 8, 384);
        }
    }
    
    if (global.attractMode)
    {
        draw_set_color(c_white);
        scrSetFont(global.fontDefault);
    }
}

if (state == STATE_READY_SET)
{
    for (var p = 0; p < 2; p++)
    {
        if (flicker8 && !global.attractMode && (numPlayers == 2 || p == 0))
        {
            with (fighter[p])
                draw_sprite_ext(s42_Selector, p, x, y - 24, 1, -1, 0, c_white, 1);
        }
    }
}

if (state == STATE_GAME_WON)
{
    draw_clear_alpha(c_black, 1);
    var block = 1;
    
    for (var i = 0; i < 384; i += 16)
    {
        for (var j = 0; j < 216; j += 16)
        {
            if (((i * j) % 12) == 0)
                block++;
            
            if (block == 4)
                block = 1;
            
            draw_sprite(s42_WallInterface, block, i, j);
        }
    }
    
    if (subState >= 2)
    {
        draw_set_color(c_black);
        draw_rectangle(80, 32, 303, 63, false);
        draw_set_color(c_white);
        scrSetFont(global.fontGradient);
        scrStringDrawExt(120, 40, "tournament_winner", 0, 18, 0);
        draw_sprite(s42_Star, 1, 88, 40);
        draw_sprite(s42_Star, 1, 96, 40);
        draw_sprite(s42_Star, 1, 104, 40);
        draw_sprite(s42_Star, 1, 88, 48);
        draw_sprite(s42_Star, 1, 96, 48);
        draw_sprite(s42_Star, 1, 104, 48);
        draw_sprite(s42_Star, 1, 272, 40);
        draw_sprite(s42_Star, 1, 280, 40);
        draw_sprite(s42_Star, 1, 288, 40);
        draw_sprite(s42_Star, 1, 272, 48);
        draw_sprite(s42_Star, 1, 280, 48);
        draw_sprite(s42_Star, 1, 288, 48);
    }
    
    if (subState >= 3)
    {
        draw_set_color(c_black);
        draw_rectangle(80, 80, 143, 159, false);
        draw_sprite(s42_Portraits, (char[0] * 2) + alt[0], 88, 88);
    }
    
    if (subState >= 4)
    {
        draw_set_color(c_black);
        draw_rectangle(160, 80, 303, 159, false);
    }
    
    if (subState >= 5)
    {
        draw_set_color(c_white);
        scrSetFont(global.fontDefault);
        draw_text_ext(168, 88, scrMessageWrite(4), 8, 128);
    }
}

if (state == STATE_GAME_OVER)
{
    draw_clear_alpha(c_black, 1);
    
    if (subState == 1 || subState == 2)
    {
        draw_set_color(c_white);
        scrSetFont(global.fontGradient);
        var tempString = scrString("game");
        draw_text(stateTimer - (8 * string_length(tempString)), 64, tempString);
        scrStringDraw(384 - stateTimer, 64, "over");
    }
    
    if (subState == 2)
    {
        if (rematches >= 1)
        {
            draw_set_color(c_white);
            scrSetFont(global.fontDefault);
            scrStringDrawCenterExt("demand_rematch", 0, 104, 8, 384, 0, 0, 4);
            scrSetFont(global.fontDefault);
            
            if (titleY == 0)
                draw_set_color(global.palette[2]);
            else
                draw_set_color(global.palette[16]);
            
            scrStringDrawCenterExt("yes", 0, 120, 8, 384, 0, 0, 3);
            
            if (titleY == 1)
                draw_set_color(global.palette[2]);
            else
                draw_set_color(global.palette[16]);
            
            scrStringDrawCenterExt("no", 0, 136, 8, 384, 0, 0, 3);
        }
        else
        {
            draw_set_color(c_white);
            scrSetFont(global.fontDefault);
            scrStringDrawCenterExt("eliminated", 0, 104, 8, 384, 0, 0, 4);
            scrSetFont(global.fontDefault);
            
            if (titleY == 0)
                draw_set_color(global.palette[2]);
            else
                draw_set_color(global.palette[16]);
            
            scrStringDrawCenterExt("try_again", 0, 120, 8, 384, 0, 0, 4);
            
            if (titleY == 1)
                draw_set_color(global.palette[2]);
            else
                draw_set_color(global.palette[16]);
            
            scrStringDrawCenterExt("quit", 0, 136, 8, 384, 0, 0, 4);
        }
    }
}

if (state == STATE_CREDITS)
{
    draw_clear_alpha(c_black, 1);
    draw_sprite_ext(charWeaponSprite[0], 0, 72, 48, 1, 1, weaponAngle, c_white, 1);
    draw_sprite_ext(charWeaponSprite[1], 0, 120, 48, 1, 1, weaponAngle, c_white, 1);
    draw_sprite_ext(charWeaponSprite[2], 0, 168, 48, 1, 1, weaponAngle, c_white, 1);
    draw_sprite_ext(charWeaponSprite[3], 0, 216, 48, 1, 1, weaponAngle, c_white, 1);
    draw_sprite_ext(charWeaponSprite[4], 0, 264, 48, 1, 1, weaponAngle, c_white, 1);
    draw_sprite_ext(charWeaponSprite[5], 0, 312, 48, 1, 1, weaponAngle, c_white, 1);
    draw_sprite_ext(charWeaponSprite[6], 0, 72, 88, 1, 1, weaponAngle, c_white, 1);
    draw_sprite_ext(charWeaponSprite[7], 0, 72, 128, 1, 1, weaponAngle, c_white, 1);
    draw_sprite_ext(charWeaponSprite[7], 0, 312, 88, 1, 1, weaponAngle, c_white, 1);
    draw_sprite_ext(charWeaponSprite[6], 0, 312, 128, 1, 1, weaponAngle, c_white, 1);
    draw_sprite_ext(charWeaponSprite[5], 0, 72, 168, 1, 1, weaponAngle, c_white, 1);
    draw_sprite_ext(charWeaponSprite[4], 0, 120, 168, 1, 1, weaponAngle, c_white, 1);
    draw_sprite_ext(charWeaponSprite[3], 0, 168, 168, 1, 1, weaponAngle, c_white, 1);
    draw_sprite_ext(charWeaponSprite[2], 0, 216, 168, 1, 1, weaponAngle, c_white, 1);
    draw_sprite_ext(charWeaponSprite[1], 0, 264, 168, 1, 1, weaponAngle, c_white, 1);
    draw_sprite_ext(charWeaponSprite[0], 0, 312, 168, 1, 1, weaponAngle, c_white, 1);
    
    if (subState == 2)
    {
        scrSetFont(global.fontGradient);
        draw_set_color(c_white);
        draw_set_alpha(stateTimer / 120);
        draw_text_centered(192, 96, scrStringExt("the_end", 0, 0, 4), 8);
        draw_set_alpha(1);
    }
}

if (state == STATE_CUTSCENE)
{
    draw_clear_alpha(c_black, 1);
    var k = 0;
    
    for (var i = 0; i < 384; i += 32)
    {
        for (var j = 0; j < 216; j += 32)
        {
            k++;
            
            if ((k % 2) == 0)
                draw_sprite(s42_CutBG, 1, i, j);
            else
                draw_sprite(s42_CutBG, 0, i, j);
        }
    }
    
    draw_set_color(c_black);
    draw_rectangle(64, 64, 319, 159, false);
    draw_set_color(c_white);
    scrSetFont(global.fontDefault);
    
    if (cutIndex == 1)
    {
        draw_text(80, 72, scrMessageWrite(4));
    }
    else if (cutIndex == 2)
    {
        draw_text_ext(80, 72, cutParagraph[1], 8, 224);
        draw_text(80, 88, scrMessageWrite(4));
    }
    else if (cutIndex == 3)
    {
        draw_text_ext(80, 72, cutParagraph[1], 8, 224);
        draw_text_ext(80, 88, cutParagraph[2], 8, 224);
        draw_text(80, 128, scrMessageWrite(4));
    }
    else if (cutIndex == 4)
    {
        draw_text_ext(80, 72, cutParagraph[1], 8, 224);
        draw_text_ext(80, 88, cutParagraph[2], 8, 224);
        draw_text_ext(80, 128, cutParagraph[3], 8, 224);
    }
}

if (state == STATE_DRAFT)
{
    draw_clear_alpha(c_black, 1);
    var block = 1;
    
    for (var i = 0; i < 384; i += 16)
    {
        for (var j = 0; j < 112; j += 16)
        {
            if (((i * j) % 12) == 0)
                block++;
            
            if (block == 4)
                block = 1;
            
            if (i >= 192)
                draw_sprite(s42_WallInterface, block + 3, i, j);
            else
                draw_sprite(s42_WallInterface, block, i, j);
        }
    }
    
    draw_set_color(c_black);
    draw_rectangle(16, 16, 79, 95, 0);
    
    if (whoseTurn == 0)
    {
        var i = teamIndex[whoseTurn];
        
        if (i <= 2)
        {
            var portraitChar;
            
            if (team[0][i] == -1)
                portraitChar = draftPool[draftIndex[0]][0];
            else
                portraitChar = team[0][i];
            
            var portraitAlt;
            
            if (portraitChar >= 10)
            {
                portraitAlt = true;
                portraitChar -= 10;
            }
            else
            {
                portraitAlt = false;
            }
            
            if (team[0][i] != -1 || whoseTurn == 0)
                draw_sprite(s42_Portraits, (portraitChar * 2) + portraitAlt, 24, 24);
        }
    }
    
    draw_set_color(c_black);
    draw_rectangle(304, 16, 367, 95, 0);
    
    if (whoseTurn == 1)
    {
        var i = teamIndex[whoseTurn];
        
        if (i <= 2)
        {
            var portraitChar;
            
            if (team[1][i] == -1)
                portraitChar = draftPool[draftIndex[1]][0];
            else
                portraitChar = team[1][i];
            
            var portraitAlt;
            
            if (portraitChar >= 10)
            {
                portraitAlt = true;
                portraitChar -= 10;
            }
            else
            {
                portraitAlt = false;
            }
            
            if (team[1][i] != -1 || whoseTurn == 1)
                draw_sprite_ext(s42_Portraits, (portraitChar * 2) + portraitAlt, 360, 24, -1, 1, 0, c_white, 1);
        }
    }
    
    draw_set_color(c_black);
    draw_rectangle(96, 48, 175, 95, 0);
    
    for (var i = 0; i <= 2; i++)
    {
        if (team[0][i] != -1)
        {
            var currSprite;
            
            if (team[0][i] < 10)
                currSprite = charSprite[team[0][i]];
            else
                currSprite = charSpriteAlt[team[0][i] - 10];
            
            draw_sprite(currSprite, 0, 112 + (24 * i), 72);
        }
    }
    
    draw_set_color(c_black);
    draw_rectangle(208, 48, 287, 95, 0);
    
    for (var i = 0; i <= 2; i++)
    {
        if (team[1][i] != -1)
        {
            var currSprite;
            
            if (team[1][i] < 10)
                currSprite = charSprite[team[1][i]];
            else
                currSprite = charSpriteAlt[team[1][i] - 10];
            
            draw_sprite_ext(currSprite, 0, 272 - (24 * i), 72, -1, 1, 0, c_white, 1);
        }
    }
    
    if (subState != 4)
    {
        if (whoseTurn == 0 || numPlayers == 2)
        {
            if (whoseTurn == 0)
                draw_set_color(global.palette[9]);
            else
                draw_set_color(global.palette[13]);
            
            scrSetFont(global.fontDefault);
            scrStringDrawCenterExt("draft_instruction", 0, 128, 8, 384, whoseTurn + 1, 0, 3);
        }
    }
    else
    {
        scrFontDefault();
        var len = string_length(scrString("draft_instruction_2"));
        var xPos = 192 - (8 * floor(len / 2));
        draw_text(xPos, 128, scrMessageWrite(4));
    }
    
    for (var i = 0; i <= 6; i++)
    {
        if (draftPool[i][1])
        {
            var currSprite;
            
            if (draftPool[i][0] < 10)
                currSprite = charSprite[draftPool[i][0]];
            else
                currSprite = charSpriteAlt[draftPool[i][0] - 10];
            
            if (whoseTurn == 0 && i == draftIndex[0])
                draw_sprite(currSprite, flicker8, 64 + (i * 40), 168);
            else if (whoseTurn == 1 && i == draftIndex[1])
                draw_sprite(currSprite, flicker8, 64 + (i * 40), 168);
            else
                draw_sprite(currSprite, 0, 64 + (i * 40), 168);
        }
    }
    
    if (subState >= 2)
    {
        if (whoseTurn == 0 && turnCount < 7)
        {
            draw_sprite(s42_Selector, 0, 64 + (draftIndex[0] * 40), 192);
            draw_set_color(global.palette[9]);
            scrStringDrawExt(56 + (draftIndex[0] * 40), 200, "p1", 0, 2, 0);
        }
        else if (whoseTurn == 1 && turnCount < 7)
        {
            draw_sprite(s42_Selector, 1, 64 + (draftIndex[1] * 40), 192);
            draw_set_color(global.palette[13]);
            scrStringDrawExt(56 + (draftIndex[1] * 40), 200, "p2", 0, 2, 0);
        }
    }
}

if (state == STATE_KO_DRAFT_INTRO)
{
    draw_clear_alpha(c_black, 1);
    
    for (var i = 0; i <= 2; i++)
    {
        var portraitChar = team[0][i];
        var portraitAlt;
        
        if (portraitChar >= 10)
        {
            portraitAlt = true;
            portraitChar -= 10;
        }
        else
        {
            portraitAlt = false;
        }
        
        draw_sprite(s42_Portraits, (portraitChar * 2) + portraitAlt, portraitX[0], 8 + (64 * i));
        portraitChar = team[1][i];
        
        if (portraitChar >= 10)
        {
            portraitAlt = true;
            portraitChar -= 10;
        }
        else
        {
            portraitAlt = false;
        }
        
        draw_sprite_ext(s42_Portraits, (portraitChar * 2) + portraitAlt, portraitX[1], 8 + (64 * i), -1, 1, 0, c_white, 1);
    }
    
    if (subState == 2)
    {
        draw_set_color(c_white);
        scrSetFont(global.fontGradient);
        scrStringDrawCenterExt("vs", 0, 104, 8, 384, 0, 4, 4);
    }
}

if (state == STATE_RING_DRAFT_INTRO)
{
    draw_clear_alpha(c_black, 1);
    draw_sprite(s42_Portraits, (char[0] * 2) + alt[0], portraitX[0], 24);
    draw_sprite_ext(s42_Portraits, (char[1] * 2) + alt[1], portraitX[1], 24, -1, 1, 0, c_white, 1);
    
    if (subState == 2)
    {
        draw_set_color(c_white);
        scrSetFont(global.fontGradient);
        draw_set_color(c_white);
        scrSetFont(global.fontGradient);
        scrStringDrawCenterExt(charName[char0], 112, 120, 8, 64, 0, 8, 4);
        scrStringDrawCenterExt(charName[char1], 208, 120, 8, 64, 0, 8, 3);
        scrStringDrawCenterExt("vs", 0, 120, 8, 384, 0, 4, 4);
        draw_sprite(s42_DraftWins, rrWins[0], portraitX[0] + 8, 184);
        draw_sprite(s42_DraftWins, rrWins[1], portraitX[1] - 48, 184);
    }
}

if (state == STATE_RING_DRAFT_OVER)
{
    draw_clear_alpha(c_black, 1);
    draw_sprite(s42_Portraits, (teamChar[0] * 2) + teamAlt[0], portraitX[0], 24);
    draw_sprite(s42_Portraits, (teamChar[2] * 2) + teamAlt[2], portraitX[1], 24);
    draw_sprite(s42_Portraits, (teamChar[1] * 2) + teamAlt[1], 168, portraitY[0]);
    
    if (subState == 2)
    {
        draw_set_color(c_white);
        scrSetFont(global.fontGradient);
        draw_set_color(c_white);
        scrSetFont(global.fontGradient);
        draw_text_centered(192, 120, scrStringVal("team_x_wins", endState + 1), 8);
        draw_set_color(global.palette[8]);
        draw_set_color(c_white);
        scrSetFont(global.fontDefault);
        scrStringDrawCE(192, 168, "final_score", 4);
        draw_text_ce(192, 184, string(rrWins[0]) + " - " + string(rrWins[1]), 2);
    }
}

if (state == STATE_OPTIONS)
{
    draw_clear_alpha(c_black, 1);
    scrSetFont(global.fontGradient);
    draw_set_color(c_white);
    scrStringDrawCenterExt("options", 0, 24, 8, 384, 0, 0, 4);
    scrSetFont(global.fontDefault);
    
    for (var i = 0; i <= maxY; i++)
    {
        if (i != titleY)
            draw_set_color(global.palette[16]);
        else
            draw_set_color(c_white);
        
        draw_text(48, 56 + (16 * i), optionName[i] + ":");
        draw_text(240, 56 + (16 * i), optionStr[i][optionIndex[i]]);
    }
    
    if (titleY == 98 && subState != 3)
        draw_set_color(c_white);
    else if (titleY == 98 && flicker4)
        draw_set_color(global.palette[2]);
    else if (titleY == 98)
        draw_set_color(c_black);
    else
        draw_set_color(global.palette[16]);
    
    scrStringDraw(48, 168, "restore_defaults");
    
    if (titleY == 99 && subState != 3)
        draw_set_color(c_white);
    else if (titleY == 99 && flicker4)
        draw_set_color(global.palette[2]);
    else if (titleY == 99)
        draw_set_color(c_black);
    else
        draw_set_color(global.palette[16]);
    
    scrStringDraw(48, 184, "done");
}

if (debugToggle)
    scrPrintValues(string_format((wins[0] / games[0]) * 100, 2, 0), string_format((wins[1] / games[1]) * 100, 2, 0), string_format((wins[2] / games[2]) * 100, 2, 0), string_format((wins[3] / games[3]) * 100, 2, 0), string_format((wins[4] / games[4]) * 100, 2, 0), string_format((wins[5] / games[5]) * 100, 2, 0), string_format((wins[6] / games[6]) * 100, 2, 0), string_format((wins[7] / games[7]) * 100, 2, 0));
