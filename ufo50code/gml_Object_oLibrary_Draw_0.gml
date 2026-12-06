var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));

if (state == STATE_GAMES && substate == SUB_INIT)
{
    draw_clear_alpha(c_black, 1);
    exit;
}

scrFontDefault();

if (state == STATE_DEBUG)
{
    scrFillScreen(0);
    var _dy = 16;
    draw_text(16, _dy, "OPEN ALL CARTS");
    _dy += 16;
    draw_text(16, _dy, "GOLD ALL CARTS");
    _dy += 16;
    draw_text(16, _dy, "CHERRY ALL CARTS");
    _dy += 16;
    
    if (maxTime)
        draw_text(16, _dy, "TIME PLAYED MAXED!");
    else
        draw_text(16, _dy, "MAX OUT TIME PLAYED");
    
    _dy += 16;
    
    if (cheevosResetAll == 0)
        draw_text(16, _dy, "RESET: CHEEVOS AND MILESTONES (->)");
    
    if (cheevosResetAll == 1)
        draw_text(16, _dy, "RESET: MILESTONES ONLY        (->)");
    
    if (cheevosResetAll == 2)
        draw_text(16, _dy, "RESET: STEAM CHEEVOS ONLY     (->)");
    
    _dy += 16;
    draw_text(16, _dy, "EXIT");
    _dy += 16;
    
    for (var j = 0; j < CART_ROWS; j++)
    {
        for (var i = 0; i < CART_COLS; i++)
        {
            var cartID = i + (CART_COLS * j) + 1;
            
            if (!gameExists[cartID])
                draw_text(16 + (i * 16), _dy + (j * 16), "X");
            else if (!played[cartID])
                draw_text(16 + (i * 16), _dy + (j * 16), ".");
            else
                draw_text(16 + (i * 16), _dy + (j * 16), winStatus[cartID]);
        }
        
        if (substate == SUB_NAV)
            draw_text((16 + (debugSelX * 16)) - 8, 16 + (debugSelY * 16), ">");
        else if (substate == SUB_NAV_CARTS)
            draw_text((16 + (debugSelX * 16)) - 8, _dy + (debugSelY * 16), ">");
    }
    
    if (global.steamReady)
        draw_text(16, 208, "STEAM READY!");
    else
        draw_text(16, 208, "STEAM NOT READY...");
}

if (state == STATE_CRACKTRO)
{
    draw_rectangle_color(8, 24, 199, 151, c_black, c_black, c_black, c_black, 0);
    
    if (substate == SUB_CRACK_WAIT)
    {
        scrSetFont(global.fontHandwriting);
        draw_set_color(global.palette[17]);
        var _str = scrStringVal("crack_launch_text", "[2");
        _str = string_line_breaks(_str, 16, 2);
        scrDrawTextInput(8, 184, _str[0], 0, 0, false);
        scrDrawTextInput(8, 192, _str[1], 0, 0, false);
        scrSetFont(global.fontThinOutline);
        draw_text(8, 200, "v1.9.5");
        scrFontDefault();
    }
    
    if (substate == SUB_CRACK_WAIT)
    {
        if (CROSS_FADE)
        {
            draw_sprite_ext(sCrackImages, crackImg, 8, 24, 1, 1, 0, c_white, 1 - fadeState);
            draw_sprite_ext(sCrackImages, crackImg + 1, 8, 24, 1, 1, 0, c_white, fadeState);
        }
        else
        {
            draw_sprite(sCrackImages, crackImg, 8, 24);
            draw_sprite_ext(sCrackFade, 0, 8, 24, 1, 1, 0, c_white, fadeState);
        }
    }
    else if (substate == SUB_CRACK_EXIT_ANIM)
    {
        if (CROSS_FADE)
        {
            draw_sprite_ext(sCrackImages, crackImg, 8 - (8 * stateCounter), 24, 1, 1, 0, c_white, 1 - fadeState);
            draw_sprite_ext(sCrackImages, crackImg + 1, 8 - (8 * stateCounter), 24, 1, 1, 0, c_white, fadeState);
        }
        else
        {
            draw_sprite(sCrackImages, crackImg, 8 - (8 * stateCounter), 24);
            draw_sprite_ext(sCrackFade, 0, 8 - (8 * stateCounter), 24, 1, 1, 0, c_white, fadeState);
        }
    }
    else if (substate == SUB_CRACK_EXIT_PLAIN)
    {
        scrFillScreen(0);
    }
}

if (state == STATE_LASER_X)
{
    scrFillScreen(0);
    draw_sprite(sLaserX, 0, 192, 92);
    scrSetFont(global.fontTall);
    draw_set_color(c_white);
    scrStringDrawCE(192, 176, "laser_x_slogan", 2);
}

if (state == STATE_INTRO)
    scrLibraryIntro(INTRO_SCENE);

if (state == STATE_LOGO)
{
    stateCounter++;
    titleStarCount++;
    
    if (titleStarCount > 360)
        titleStarCount = 0;
    
    var _showCopyright = true;
    var TOP = _xv + 8;
    var OP_GAP = 12;
    var screenShakeY = 0;
    
    if (screenShakeCount > 0)
        screenShakeY = screenShakeCount % 2;
    
    draw_sprite(sIntroBG1, 0, 0, screenShakeY);
    draw_sprite(sIntroBG2, 0, 0, 1080);
    
    if (titleStarCount >= 340)
        draw_sprite(sTitleStar, floor((titleStarCount - 340) / 2), 320, 16 + screenShakeY);
    
    var _parallaxShift = floor(parallaxCounter % 384);
    draw_sprite(sIntroBGParallax, 0, _parallaxShift - 384, screenShakeY);
    draw_sprite(sIntroBGParallax, 0, _parallaxShift, screenShakeY);
    draw_sprite_ext(sTitleScreenPilot, 0, 64, 216 + screenShakeY, 1, 1, 0, c_white, 1);
    draw_sprite_ext(sTitleScreenIsabelle, 0, 320, 216 + screenShakeY, 1, 1, 0, c_white, 1);
    var _logoY = 0;
    
    if (_showCopyright)
        _logoY = -16;
    
    draw_sprite(sUFO50, 0, _xv + 192, 100 + _logoY + screenShakeY);
    scrDrawTextInput(_xv + 192, 176 + _logoY + screenShakeY, scrStringVal("title_button_start", "[2]"), 0, 0, 4);
    
    if (global.language != global.LANG_JAPANESE)
        scrDrawTextInput(_xv + 192, 192 + _logoY + screenShakeY, scrStringVal("title_button_menu", "[E]"), 0, 0, 4);
    else
        scrDrawTextInput(_xv + 192, 192 + _logoY + screenShakeY, scrStringVal("title_button_menu", "[E]"), 0, 0, 2);
    
    if (_showCopyright)
        draw_text_ce(_xv + 192, 200 + screenShakeY, "@ 1989 " + scrStringManual("copyright_ufo_soft", 0), 2);
}

if (state == STATE_PROFILE && !global.PROFILE_PRELOAD)
{
    draw_sprite(sIntroBG1, 0, 0, 0);
    draw_sprite(sIntroBG2, 0, 0, 1080);
    var _parallaxShift = floor(parallaxCounter % 384);
    draw_sprite(sIntroBGParallax, 0, _parallaxShift - 384, 0);
    draw_sprite(sIntroBGParallax, 0, _parallaxShift, 0);
    draw_set_alpha(0.5);
    scrFillScreen(0);
    draw_set_alpha(1);
    
    if (substate == SUB_CONFIRM_DELETE)
    {
        scrDrawMenuBorder(80, 8, 224, 32);
        scrSetFont(global.fontTall);
        scrStringDrawCE(192, 16, "prof_head_confirm_delete", 4);
        scrDrawMenuBorder(8, 40, 368, 64);
        scrSetFont(global.fontDefault);
        scrStringDrawWrap(24, 56, "prof_text_confirm_delete", 16, 336);
        scrDrawMenuBorder(296, 112, 80, 48);
        
        if (stateCounter == 0)
            draw_set_color(global.palette[3]);
        else
            draw_set_color(c_white);
        
        if (global.language != global.LANG_JAPANESE)
            scrStringDrawCE(336, 124, "prof_op_delete", 4);
        else
            scrStringDraw(312, 124, "prof_op_delete");
        
        if (stateCounter == 1)
            draw_set_color(global.palette[3]);
        else
            draw_set_color(c_white);
        
        if (global.language != global.LANG_JAPANESE)
            scrStringDrawCE(336, 140, "prof_op_back", 4);
        else
            scrStringDraw(312, 140, "prof_op_back");
        
        draw_sprite(sMenuHand, 0, 280, 120 + (16 * stateCounter));
    }
    
    if (substate == SUB_CONFIRM_OVERWRITE)
    {
        scrDrawMenuBorder(80, 8, 224, 32);
        scrSetFont(global.fontTall);
        scrStringDrawCE(192, 16, "prof_head_confirm_overwrite", 4);
        scrDrawMenuBorder(8, 40, 368, 64);
        scrSetFont(global.fontDefault);
        scrStringDrawWrap(24, 56, "prof_text_confirm_overwrite", 16, 336);
        scrDrawMenuBorder(296, 112, 80, 48);
        
        if (stateCounter == 0)
            draw_set_color(global.palette[3]);
        else
            draw_set_color(c_white);
        
        if (global.language != global.LANG_JAPANESE)
            scrStringDrawCE(336, 124, "prof_op_copy", 4);
        else
            scrStringDraw(312, 124, "prof_op_copy");
        
        if (stateCounter == 1)
            draw_set_color(global.palette[3]);
        else
            draw_set_color(c_white);
        
        if (global.language != global.LANG_JAPANESE)
            scrStringDrawCE(336, 140, "prof_op_back", 4);
        else
            scrStringDraw(312, 140, "prof_op_back");
        
        draw_sprite(sMenuHand, 0, 280, 120 + (16 * stateCounter));
    }
    
    var top, fileHeight;
    
    if (substate == SUB_CONFIRM_DELETE || substate == SUB_CONFIRM_OVERWRITE)
    {
        top = 112;
        var left = 8;
        fileHeight = 56;
        var f = menuSel + 1;
        scrDrawProfile(left, top, f);
    }
    
    if (substate != SUB_CONFIRM_DELETE && substate != SUB_CONFIRM_OVERWRITE)
    {
        top = 48;
        fileHeight = 40;
        
        for (var i = 0; i < global.NUM_PROFILES_ACCESSIBLE; i++)
        {
            var menuSelXoff = 0;
            
            if (i == menuSel)
                menuSelXoff = 4;
            
            var f = i + 1;
            scrDrawProfile(64 + menuSelXoff, top + (i * fileHeight), f);
        }
    }
    
    var _handX = 50;
    
    if (substate == SUB_CLEANUP || substate == SUB_LOAD)
    {
        scrDrawMenuBorder(96, 8, 192, 24);
        scrSetFont(global.fontDefault);
        scrStringDrawCE(192, 16, "prof_head_select_profile", 4);
        
        if (menuSel < global.NUM_PROFILES_ACCESSIBLE)
            draw_sprite(sMenuHand, 0, _handX, top + (menuSel * fileHeight) + 9);
        
        var selPos = global.NUM_PROFILES_ACCESSIBLE;
        var yPos = top + (selPos * fileHeight);
        draw_sprite(sMenuCopy, 0, 72 + ((menuSel == selPos) * 10), yPos + 8);
        
        if (menuSel == selPos)
        {
            scrSetFont(global.fontTall);
            scrStringDraw(104, yPos, "prof_menu_copy");
            draw_sprite(sMenuHand, 0, _handX, yPos + 1);
        }
        
        selPos = global.NUM_PROFILES_ACCESSIBLE + 1;
        yPos = (top + (selPos * fileHeight)) - 16;
        draw_sprite(sMenuBomb, 0, 72 + ((menuSel == selPos) * 10), yPos + 8);
        
        if (menuSel == selPos)
        {
            scrSetFont(global.fontTall);
            scrStringDraw(104, yPos, "prof_menu_delete");
            draw_sprite(sMenuHand, 0, _handX, yPos + 1);
        }
    }
    
    if (substate == SUB_DELETE)
    {
        scrDrawMenuBorder(96, 8, 192, 24);
        scrSetFont(global.fontDefault);
        scrStringDrawCE(192, 16, "prof_head_delete", 4);
        
        if (menuSel < global.NUM_PROFILES_ACCESSIBLE)
            draw_sprite(sMenuBomb, 0, 48, top + (menuSel * fileHeight) + 16);
        
        var selPos = global.NUM_PROFILES_ACCESSIBLE;
        var yPos = top + (selPos * fileHeight);
        scrSetFont(global.fontTall);
        scrStringDraw(72 + ((menuSel == selPos) * 8), yPos, "prof_menu_back");
        
        if (menuSel == selPos)
            draw_sprite(sMenuHand, 0, _handX, yPos + 1);
    }
    
    if (substate == SUB_COPY_FROM)
    {
        scrDrawMenuBorder(96, 8, 192, 24);
        scrSetFont(global.fontDefault);
        scrStringDrawCE(192, 16, "prof_head_copy_from", 4);
        
        if (menuSel < global.NUM_PROFILES_ACCESSIBLE)
            draw_sprite(sMenuCopy, 0, 48, top + (menuSel * fileHeight) + 16);
        
        var selPos = global.NUM_PROFILES_ACCESSIBLE;
        var yPos = top + (selPos * fileHeight);
        scrSetFont(global.fontTall);
        scrStringDraw(72 + ((menuSel == selPos) * 8), yPos, "prof_menu_back");
        
        if (menuSel == selPos)
            draw_sprite(sMenuHand, 0, _handX, yPos + 1);
    }
    
    if (substate == SUB_COPY_TO)
    {
        scrDrawMenuBorder(96, 8, 192, 24);
        scrSetFont(global.fontDefault);
        scrStringDrawCE(192, 16, "prof_head_copy_to", 4);
        
        if (menuSel < global.NUM_PROFILES_ACCESSIBLE)
            draw_sprite(sMenuHand, 0, _handX, top + (menuSel * fileHeight) + 9);
        
        draw_sprite(sMenuCopy, 0, 48, top + (copyFrom * fileHeight) + 16);
        var selPos = global.NUM_PROFILES_ACCESSIBLE;
        var yPos = top + (selPos * fileHeight);
        scrSetFont(global.fontTall);
        scrStringDraw(72 + ((menuSel == selPos) * 8), yPos, "prof_menu_back");
        
        if (menuSel == selPos)
            draw_sprite(sMenuHand, 0, _handX, yPos + 1);
    }
}

if (state == STATE_GAMES)
{
    var _darkenBG = false;
    
    if (substate == SUB_GAME_INSPECT)
        _darkenBG = true;
    
    if (substate == SUB_PET_COLLECTION)
        _darkenBG = true;
    
    if (substate == SUB_PROGRESS_STATS)
        _darkenBG = true;
    
    if (_darkenBG)
    {
        draw_set_color(c_black);
        draw_set_alpha(0.75);
        draw_rectangle(_xv, _yv, _xv + 384, _yv + 216, false);
        draw_set_alpha(1);
        draw_set_color(c_white);
    }
    
    if (substate == SUB_NAV || substate == SUB_GAME_INSPECT)
    {
        var _TEXT_Y = 206 + global.jpvoff;
        var _infoBarSprite;
        
        if (global.language != global.LANG_JAPANESE)
            _infoBarSprite = sInfoBar;
        else
            _infoBarSprite = sInfoBar_JP;
        
        if (infoBarFlip != -1)
        {
            infoBarFlip++;
            var _frame = floor(lerp(5, 8, infoBarFlip / 12));
            draw_sprite(_infoBarSprite, _frame, 0, 200);
            
            if (infoBarFlip == 12)
                infoBarFlip = -1;
        }
        else
        {
            draw_sprite(_infoBarSprite, 0, 0, 200);
            var _gameNum = string_format(global.selGame, 2, 0);
            _gameNum = string_replace(_gameNum, " ", "0");
            var _gameName = global.mGameTitle[global.selGame];
            var _comboName = scrStringFormat("{0} {1}", _gameNum, _gameName);
            draw_text(8, _TEXT_Y, _comboName);
            
            if (favs[global.selGame])
            {
                if (global.language != global.LANG_JAPANESE)
                    draw_sprite(sFav, 0, 176, 206);
                else
                    draw_sprite(sFav, 0, 24, 206);
            }
            
            var _year = string(floor(global.mGameYear[global.selGame]));
            
            if (global.language != global.LANG_JAPANESE)
                draw_text(200, _TEXT_Y, _year);
            else
                draw_text(184, _TEXT_Y, _year + "ねん");
            
            if (global.arcadeCabinetMode)
            {
                if (substate == SUB_GAME_INSPECT)
                    scrDrawTextInput(248, _TEXT_Y, scrStringVal("bar_exit", "[1]"), 0, 0, false);
                else
                    scrDrawTextInput(248, _TEXT_Y, scrStringVal("bar_play_info", "[2]", "[1]"), 0, 0, false);
            }
            else if (substate == SUB_GAME_INSPECT)
            {
                scrDrawTextInput(248, _TEXT_Y, scrStringVal("bar_fave_exit", "[2]", "[1]"), 0, 0, false);
            }
            else if (!played[global.selGame])
            {
                scrDrawTextInput(248, _TEXT_Y, scrStringVal("bar_play_info", "[2]", "[1]"), 0, 0, false);
            }
            else
            {
                draw_text(248, _TEXT_Y, strProgress[global.selGame]);
            }
        }
    }
    
    if (substate == SUB_SORT_SELECT || substate == SUB_SORT_PERFORM || substate == SUB_PET_COLLECTION || substate == SUB_PROGRESS_STATS)
    {
        var _TEXT_Y = 206 + global.jpvoff;
        var _infoBarSprite;
        
        if (global.language != global.LANG_JAPANESE)
            _infoBarSprite = sInfoBar;
        else
            _infoBarSprite = sInfoBar_JP;
        
        if (global.selSort == global.SORT_FAVORITE)
        {
            var _numFavs = 0;
            
            for (var i = 1; i <= global.NUM_GAMES; i++)
                _numFavs += favs[i];
            
            if (_numFavs == 0)
            {
                scrDrawMenuBorder(_xv + 90, _yv + 48, 210, 72);
                scrSetFont(global.fontNoShadow);
                draw_set_color(global.palette[5]);
                scrStringDrawCE(_xv + 192, _yv + 64, "fave_no_favorites", 2);
                scrFontDefault();
                var str = string_line_breaks(scrStringVal("fave_instructions", "[2]"), 22, 4);
                scrDrawTextInput(_xv + 192, _yv + 80, str[0], 0, 0, 2);
                scrDrawTextInput(_xv + 192, _yv + 88, str[1], 0, 0, 2);
                scrDrawTextInput(_xv + 192, _yv + 96, str[2], 0, 0, 2);
                scrDrawTextInput(_xv + 192, _yv + 104, str[3], 0, 0, 2);
            }
        }
        
        if (infoBarFlip != -1)
        {
            infoBarFlip++;
            var _frame = floor(lerp(1, 4, infoBarFlip / 12));
            draw_sprite(_infoBarSprite, _frame, 0, 200);
            
            if (infoBarFlip == 12)
                infoBarFlip = -1;
        }
        else
        {
            draw_sprite(_infoBarSprite, 4, 0, 200);
            
            if (global.all50 > 0)
            {
                draw_text(8, 206, scrString("bar_time"));
                
                if (global.all50 == 1)
                    draw_text(88, _TEXT_Y, scrTimeFormat(global.goldTimeAll, 4));
                else
                    draw_text(88, _TEXT_Y, scrTimeFormat(global.cherryTimeAll, 4));
            }
            else
            {
                draw_text(8, _TEXT_Y, scrString("bar_filter"));
                var _xLeftChange = -32;
                var _sortName = string_even(global.SORT_DISPLAY_NAME[global.selSort], 3);
                
                if (global.selSort == global.SORT_MULTIPLAYER)
                {
                    if (global.multStyle == 1)
                        _sortName = scrStringEven("filter_name_coop", 3);
                    else if (global.multStyle == 2)
                        _sortName = scrStringEven("filter_name_versus", 3);
                }
                
                var _xLeft = (232 + _xLeftChange) - ((string_length(_sortName) * 8) / 2);
                
                if (global.selSort == global.SORT_PET)
                {
                    draw_sprite(sWinIcons, global.GARDEN_WIN, _xLeft - 8, _TEXT_Y);
                    _xLeft += 8;
                }
                
                draw_text(_xLeft, _TEXT_Y, _sortName);
                
                if (substate != SUB_PET_COLLECTION && substate != SUB_PROGRESS_STATS)
                {
                    if ((floor(stateCounter / 12) % 2) == 0)
                    {
                        if (tPageCycleLeft == 0)
                            draw_sprite_ext(sLittleArrow, 0, 168 + _xLeftChange, _TEXT_Y, -1, 1, 0, global.palette[5], 1);
                        
                        if (tPageCycleRight == 0)
                            draw_sprite_ext(sLittleArrow, 0, 295 + _xLeftChange, _TEXT_Y, 1, 1, 0, global.palette[5], 1);
                    }
                }
                
                scrFontDefault();
                var _sortButtonX = 304;
                
                if (substate == SUB_SORT_SELECT && global.selSort == global.SORT_MULTIPLAYER)
                {
                    scrDrawTextInput(_sortButtonX, _TEXT_Y, scrStringVal("filter_button_type", "[2"), 0, 0, false);
                }
                else if (substate == SUB_SORT_SELECT && global.selSort == global.SORT_RANDOM)
                {
                    scrDrawTextInput(_sortButtonX, _TEXT_Y, scrStringVal("filter_button_remix", "[2"), 0, 0, false);
                }
                else if (substate == SUB_SORT_SELECT && global.selSort == global.SORT_PET)
                {
                    scrDrawTextInput(_sortButtonX, _TEXT_Y, scrStringVal("filter_button_list", "[2"), 0, 0, false);
                }
                else if (global.selSort == global.SORT_PET)
                {
                    scrDrawTextInput(_sortButtonX, _TEXT_Y, scrStringVal("filter_button_close", "[2"), 0, 0, false);
                }
                else if (substate == SUB_SORT_SELECT && global.selSort == global.SORT_PROGRESS)
                {
                    if (global.goldWins == 50)
                        scrDrawTextInput(_sortButtonX, _TEXT_Y, scrStringVal("filter_button_times", "[2"), 0, 0, false);
                }
                else if (global.selSort == global.SORT_PROGRESS)
                {
                    scrDrawTextInput(_sortButtonX, _TEXT_Y, scrStringVal("filter_button_close", "[2"), 0, 0, false);
                }
            }
        }
        
        if (substate == SUB_PET_COLLECTION)
        {
            scrDrawMenuBorderCentered(16, 352, 168);
            
            for (var j = 0; j < 5; j++)
            {
                for (var i = 0; i < 10; i++)
                {
                    var _itemChronID = (j * 10) + i + 1;
                    var _itemID = global.mGameID[_itemChronID];
                    
                    if (petItemSelX == i && petItemSelY == j)
                    {
                        draw_sprite(sPet_ItemIcons16_Chron, 51, (31 + (i * 34)) - 16, 32 + (j * 24));
                        
                        if (instance_exists(oPet_Buddy) && gardenStatus[_itemChronID])
                        {
                            draw_text(32, 168, oPet_Buddy.itemName[_itemID] + " (" + global.mGameTitle[_itemChronID] + ")");
                        }
                        else
                        {
                            draw_set_color(global.palette[16]);
                            draw_text(32, 168, "??? (" + global.mGameTitle[_itemChronID] + ")");
                        }
                    }
                    
                    if (gardenStatus[_itemChronID])
                        draw_sprite(sPet_ItemIcons16_Chron, _itemChronID, 31 + (i * 34), 32 + (j * 24));
                    else
                        draw_sprite(sPet_ItemIcons16_Chron, 0, 31 + (i * 34), 32 + (j * 24));
                }
            }
        }
        
        if (substate == SUB_PROGRESS_STATS)
        {
            var _progMenuX = 90;
            var _progMenuY = 48;
            var _progMenuWidth = 210;
            var _progMenuHeight = 72;
            scrDrawMenuBorder(_progMenuX, _progMenuY, _progMenuWidth, _progMenuHeight);
            var _progTextX = _progMenuX + 16;
            var _progTextY = _progMenuY + 24;
            var _progTimeDiffX = 64;
            draw_sprite(sWinIcons, global.GOLD_WIN, _progTextX, _progTextY);
            var winString;
            
            if (global.goldWins < 10)
                winString = "0" + string(global.goldWins) + "/50";
            else
                winString = string(global.goldWins) + "/50";
            
            draw_text(_progTextX + 8, _progTextY, winString);
            draw_set_halign(fa_right);
            draw_text((_progMenuX + _progMenuWidth) - 16, _progTextY, scrTimeFormat(global.goldTimeAll, 4));
            draw_set_halign(fa_left);
            _progTextY += 16;
            draw_sprite(sWinIcons, global.CHERRY_WIN, _progTextX, _progTextY);
            
            if (global.cherryWins < 10)
                winString = "0" + string(global.cherryWins) + "/50";
            else
                winString = string(global.cherryWins) + "/50";
            
            draw_text(_progTextX + 8, _progTextY, winString);
            draw_set_halign(fa_right);
            
            if (global.cherryWins == 50)
                draw_text((_progMenuX + _progMenuWidth) - 16, _progTextY, scrTimeFormat(global.cherryTimeAll, 4));
            else
                draw_text((_progMenuX + _progMenuWidth) - 16, _progTextY, string(floor((global.cherryWins / 50) * 100)) + "%");
            
            draw_set_halign(fa_left);
        }
    }
    
    if (substate == SUB_GAME_INSPECT)
    {
        if (instance_exists(selCart))
        {
            var _img = 0;
            
            if (!selCart.active)
                _img = 1;
            else if (!selCart.dustedOff)
                _img = 1;
            else if (selCart.winStatus == global.GOLD_WIN)
                _img = 2;
            else if (selCart.winStatus == global.CHERRY_WIN)
                _img = 3;
            
            draw_sprite(selCart.sprite_index, _img, selCart.x, selCart.y);
            
            if (selCart.active)
            {
                var ICON_SHIFT_X = 3;
                var ICON_SHIFT_Y = 1;
                
                if (selCart.dustedOff)
                {
                    draw_sprite(sIconGraphics, (selCart.myMonoIcon - 1) * 2, selCart.x + ICON_SHIFT_X, selCart.y + ICON_SHIFT_Y);
                }
                else
                {
                    draw_sprite(sIconGraphics, ((selCart.myMonoIcon - 1) * 2) + 1, selCart.x + ICON_SHIFT_X, selCart.y + ICON_SHIFT_Y);
                    draw_sprite_ext(sIconCobwebFull, selCart.iconID % 6, selCart.x, selCart.y, 1, 1, 0, c_white, 1);
                }
            }
            
            var _windowX;
            
            if (selCart.xOrig < 192)
                _windowX = selCart.x + CART_WIDTH;
            else
                _windowX = selCart.xOrig - (5 * CART_WIDTH);
            
            _windowY = min(selCart.yOrig, CART_OFFY + ((CART_ROWS - 3) * CART_HEIGHT));
            var _windowFullWidth = (5 * CART_WIDTH) - 4;
            var _windowCurrWidth = lerp(0, _windowFullWidth, stateCounter);
            var _windowHeight = (CART_HEIGHT * 3) - 3;
            
            if (selCart.xOrig < 192)
                scrDrawMenuBorder(_windowX, _windowY, _windowCurrWidth, _windowHeight);
            else
                scrDrawMenuBorder((_windowX + _windowFullWidth) - _windowCurrWidth, _windowY, _windowCurrWidth, _windowHeight);
            
            _textX = _windowX + 8;
            _textY = _windowY + 8;
            var _textWidth = _windowFullWidth - 16;
            
            if (stateCounter >= 1)
            {
                scrSetFont(global.fontTall);
                var _gameName = global.mGameTitle[global.selGame];
                draw_text(_textX, _textY, _gameName);
                scrFontDefault();
                
                if (infoBuddyIdleCount > (infoBuddyIdleCountMax - infoBuddyIdleAnimLen))
                    draw_sprite(sInfoBuddy, pageIcon[currPage] + 7, (_textX + _textWidth) - 16, _textY);
                else
                    draw_sprite(sInfoBuddy, pageIcon[currPage], (_textX + _textWidth) - 16, _textY);
                
                _textY += 16;
                var _pos = 0;
                
                for (var i = 0; i < array_length(hasPage); i++)
                {
                    if (hasPage[i])
                    {
                        if (currPage != i)
                            draw_sprite(sInfoIcons, pageIcon[i], _textX + (16 * _pos), _textY);
                        
                        _pos++;
                    }
                }
                
                _pos = 0;
                
                for (var i = 0; i < array_length(hasPage); i++)
                {
                    if (hasPage[i])
                    {
                        if (currPage == i)
                        {
                            draw_sprite(sInfoTabs, global.BG_TAB_IMG[global.libraryBG], _textX + (16 * _pos), _textY);
                            draw_sprite(sInfoIcons, pageIconSel[i], _textX + (16 * _pos), _textY);
                        }
                        
                        _pos++;
                    }
                }
                
                _textY += 8;
                
                if (global.language != global.LANG_JAPANESE)
                {
                    draw_set_color(global.palette[global.BG_MAIN_COLOR[global.libraryBG]]);
                    draw_rectangle(_textX, _textY + 1, (_textX + _windowFullWidth) - 17, _textY + 8, false);
                    draw_set_color(c_black);
                    scrSetFont(global.fontNoShadow);
                    draw_text(_textX, _textY + 1, pageName[currPage]);
                }
                else
                {
                    draw_set_color(global.palette[global.BG_MAIN_COLOR[global.libraryBG]]);
                    draw_rectangle(_textX, _textY + 1, (_textX + _windowFullWidth) - 17, _textY + 9, false);
                    draw_set_color(c_black);
                    scrSetFont(global.fontNoShadow);
                    draw_text(_textX + 1, _textY + 2, pageName[currPage]);
                }
                
                scrFontDefault();
                _textY += 16;
                
                if (numSubPages[currPage] > 1)
                {
                    var navColor = global.palette[global.BG_MAIN_COLOR[global.libraryBG]];
                    var shiftY;
                    
                    if (arrowCounter < 0)
                        shiftY = -2;
                    else
                        shiftY = 0;
                    
                    draw_sprite_ext(sLittleArrow, 1, (_textX + (0.5 * _textWidth)) - 16, _textY + 48 + shiftY + 3, 1, 1, 0, navColor, 1);
                    draw_set_color(navColor);
                    draw_text((_textX + (0.5 * _textWidth)) - 8, _textY + 48 + 3, string(currSubPage + 1) + "/" + string(numSubPages[currPage]));
                    draw_set_color(c_white);
                    
                    if (arrowCounter > 0)
                        shiftY = 2;
                    else
                        shiftY = 0;
                    
                    draw_sprite_ext(sLittleArrow, 3, _textX + (0.5 * _textWidth) + 16, _textY + 48 + shiftY + 3, 1, 1, 0, navColor, 1);
                }
                
                if (currPage == PAGE_DESCRIPTION)
                {
                    var _start = 0;
                    var _end = NUM_LINES - 1;
                    
                    if (numSubPages[currPage] > 1)
                    {
                        _start = currSubPage * NUM_LINES_MULTI;
                        _end = (_start + NUM_LINES_MULTI) - 1;
                    }
                    
                    for (var i = _start; i <= min(array_length(descContent) - 1, _end); i++)
                    {
                        if (descType[i] == DESC_GENRES)
                        {
                            scrSetFont(global.fontNoShadow);
                            draw_set_color(global.palette[5]);
                            draw_text(_textX, _textY - 1, descContent[i]);
                            scrFontDefault();
                            _textY += 8;
                        }
                        else if (descType[i] == DESC_MAIN)
                        {
                            draw_text(_textX, _textY, descContent[i]);
                            _textY += 8;
                        }
                    }
                }
                else if (currPage == PAGE_STATISTICS && is_array(statContent))
                {
                    var _start = 0;
                    var _end = NUM_LINES - 1;
                    
                    if (numSubPages[currPage] > 1)
                    {
                        _start = currSubPage * NUM_LINES_MULTI;
                        _end = (_start + NUM_LINES_MULTI) - 1;
                    }
                    
                    for (var i = _start; i <= min(array_length(statContent) - 1, _end); i++)
                    {
                        if (!statAlignRight[i])
                        {
                            draw_text(_textX, _textY, statContent[i]);
                            _textY += 8;
                        }
                        else
                        {
                            draw_set_halign(fa_right);
                            draw_text(_textX + _textWidth, _textY, statContent[i]);
                            draw_set_halign(fa_left);
                            _textY += 8;
                        }
                    }
                }
                else if (currPage == PAGE_STATISTICS && !is_array(statContent))
                {
                    draw_set_color(global.palette[16]);
                    draw_text(_textX, _textY, scrString("info_stat_empty"));
                    scrFontDefault();
                }
                else if (currPage == PAGE_AWARDS && is_array(awdContent))
                {
                    var _start = 0;
                    var _end = NUM_LINES - 1;
                    
                    if (numSubPages[currPage] > 1)
                    {
                        _start = currSubPage * NUM_LINES_MULTI;
                        _end = (_start + NUM_LINES_MULTI) - 1;
                    }
                    
                    for (var i = _start; i <= min(array_length(awdContent) - 1, _end); i++)
                    {
                        if (awdType[i] == global.GOLD_WIN)
                            draw_set_color(global.palette[3]);
                        else if (awdType[i] == global.CHERRY_WIN)
                            draw_set_color(global.palette[7]);
                        else if (awdType[i] == global.GARDEN_WIN)
                            draw_set_color(c_white);
                        
                        draw_text_with_sprites(_textX, _textY, awdContent[i], sWinIcons, awdType[i]);
                        _textY += 8;
                    }
                }
                else if (currPage == PAGE_AWARDS && !is_array(awdContent))
                {
                    draw_set_color(global.palette[16]);
                    draw_text(_textX, _textY, scrString("info_awd_empty"));
                    scrFontDefault();
                }
                else if (currPage == PAGE_GARDEN && is_array(gardenContent))
                {
                    var _start = 0;
                    var _end = NUM_LINES - 1;
                    
                    if (numSubPages[currPage] > 1)
                    {
                        _start = currSubPage * NUM_LINES_MULTI;
                        _end = (_start + NUM_LINES_MULTI) - 1;
                    }
                    
                    for (var i = _start; i <= min(array_length(gardenContent) - 1, _end); i++)
                    {
                        draw_text_with_sprites(_textX, _textY, gardenContent[i], -1, -1, sWinIcons, gardenWinIcon[i]);
                        _textY += 8;
                    }
                }
                else if (currPage == PAGE_GARDEN && !is_array(gardenContent))
                {
                    draw_set_color(global.palette[16]);
                    draw_text(_textX, _textY, scrString("info_garden_empty"));
                    scrFontDefault();
                }
                else if (currPage == PAGE_TIME_SPENT && selPlays > 0)
                {
                    draw_text(_textX, _textY, scrString("info_time_plays"));
                    _textY += 8;
                    draw_set_halign(fa_right);
                    draw_text(_textX + _textWidth, _textY, string(selPlays));
                    draw_set_halign(fa_left);
                    _textY += 8;
                    draw_text(_textX, _textY, scrString("info_time_total_playtime"));
                    _textY += 8;
                    draw_set_halign(fa_right);
                    draw_text(_textX + _textWidth, _textY, selPlaytime);
                    draw_set_halign(fa_left);
                    _textY += 8;
                    draw_text(_textX, _textY, scrString("info_time_ranking"));
                    _textY += 8;
                    draw_set_halign(fa_right);
                    
                    if (selPlayRanking == 1)
                        draw_text(_textX + _textWidth, _textY, scrString("info_time_rank_1st"));
                    else if (selPlayRanking == 21 || selPlayRanking == 31 || selPlayRanking == 41)
                        draw_text(_textX + _textWidth, _textY, scrStringVal("info_time_rank_st", selPlayRanking));
                    else if (selPlayRanking == 2 || selPlayRanking == 22 || selPlayRanking == 32 || selPlayRanking == 42)
                        draw_text(_textX + _textWidth, _textY, scrStringVal("info_time_rank_nd", selPlayRanking));
                    else if (selPlayRanking == 3 || selPlayRanking == 23 || selPlayRanking == 33 || selPlayRanking == 43)
                        draw_text(_textX + _textWidth, _textY, scrStringVal("info_time_rank_rd", selPlayRanking));
                    else
                        draw_text(_textX + _textWidth, _textY, scrStringVal("info_time_rank_th", selPlayRanking));
                    
                    draw_set_halign(fa_left);
                    _textY += 8;
                }
                else if (currPage == PAGE_TIME_SPENT && selPlays == 0)
                {
                    draw_set_color(global.palette[16]);
                    draw_text(_textX, _textY, scrString("info_time_empty"));
                    scrFontDefault();
                }
                else if (currPage == PAGE_HISTORY)
                {
                    var _start = 0;
                    var _end = NUM_LINES - 1;
                    
                    if (numSubPages[currPage] > 1)
                    {
                        _start = currSubPage * NUM_LINES_MULTI;
                        _end = (_start + NUM_LINES_MULTI) - 1;
                    }
                    
                    for (var i = _start; i <= min(array_length(histContent) - 1, _end); i++)
                    {
                        if (histType[i] == HIST_DATE)
                        {
                            scrSetFont(global.fontNoShadow);
                            draw_set_color(global.palette[5]);
                            draw_text(_textX, _textY - 1, histContent[i]);
                            scrFontDefault();
                            _textY += 8;
                        }
                        else if (histType[i] == HIST_MAIN)
                        {
                            draw_text(_textX, _textY, histContent[i]);
                            _textY += 8;
                        }
                    }
                }
                else if (currPage == PAGE_CONTROLS)
                {
                    var _start = 0;
                    var _end = NUM_LINES - 1;
                    
                    if (numSubPages[currPage] > 1)
                    {
                        _start = currSubPage * NUM_LINES_MULTI;
                        _end = (_start + NUM_LINES_MULTI) - 1;
                    }
                    
                    for (var i = _start; i <= min(array_length(ctrlContent) - 1, _end); i++)
                    {
                        scrDrawTextInput(_textX, _textY, ctrlContent[i], 0, 0, 0);
                        _textY += 8;
                    }
                }
            }
        }
    }
}

if (state == STATE_PRE_GAMES_BUFFER)
    scrFillScreen(0);
