if (state == STATE_TERMINAL && substate == SUB_INIT)
{
    draw_clear_alpha(c_black, 1);
    exit;
}

var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));
var _xTip = _xview + 192;
var _yTip = _yview + 200;
scrFontDefault();

if (drawMenu)
{
    var TOP = _yview + 44;
    var LEFT_TEXT_X = ((_xview + 192) - floor(MENU_WIDTH / 2)) + 16;
    var RIGHT_TEXT_X = (_xview + 192 + floor(MENU_WIDTH / 2)) - 16;
    
    if (scrInGame())
    {
        scrFillScreen(0);
        draw_sprite(sPauseMenuBG, 0, _xview, _yview);
        draw_sprite(sPauseMenuBG, 1, _xview + 320, _yview);
        
        if (global.cheatedNoSave)
            draw_sprite(sSaveIconNoStatic, 0, (_xview + 384) - 16, (_yview + 216) - 16);
    }
    else if (OP_MILESTONES != -1)
    {
        scrFillScreen(0);
        draw_sprite(sPauseMenuBG_LX, 0, _xview, _yview);
        draw_sprite(sPauseMenuBG_LX, 1, _xview + 280, _yview);
    }
    
    scrDrawMenuBorderCentered(32, MENU_WIDTH, MENU_HEIGHT);
    draw_set_color(global.palette[16]);
    scrSetFont(global.fontTall);
    scrDrawTextCentered(string_even(menuHeader, 3), _xview, _yview + 8, 8, 384);
    scrFontDefault();
    
    if (is_array(itemType))
    {
        var _yPos = TOP;
        
        for (var i = 0; i < array_length(itemType); i++)
        {
            if (menuSel == i)
            {
                draw_set_color(global.palette[16]);
                var _selBarX = 87;
                var _selBarWidth = 210;
                var _selBarHeight = 7;
                var _selBarIconID = -1;
                
                if (itemType[menuSel] == TYPE_SINGLE || itemType[menuSel] == TYPE_SINGLE_CONFIRM)
                {
                    _selBarHeight = 16;
                    
                    if (state == 0)
                    {
                        if (OP_MILESTONES == -1)
                        {
                            switch (menuSel)
                            {
                                case OP_OPTIONS:
                                    _selBarIconID = 0;
                                    break;
                                
                                case OP_PROSET:
                                    _selBarIconID = 1;
                                    break;
                                
                                case OP_TERMINAL:
                                    _selBarIconID = 2;
                                    break;
                                
                                case OP_LIBRARY:
                                    _selBarIconID = 5;
                                    break;
                                
                                case OP_PROFILE:
                                    _selBarIconID = 6;
                                    break;
                                
                                case OP_QUIT:
                                    _selBarIconID = 7;
                                    break;
                            }
                        }
                        else
                        {
                            switch (menuSel)
                            {
                                case OP_OPTIONS:
                                    _selBarIconID = 0;
                                    break;
                                
                                case OP_MILESTONES:
                                    _selBarIconID = 8;
                                    break;
                                
                                case OP_LANGUAGE:
                                    _selBarIconID = 9;
                                    break;
                                
                                case OP_LIBRARY:
                                    _selBarIconID = 3;
                                    break;
                                
                                case OP_QUIT:
                                    _selBarIconID = 7;
                                    break;
                            }
                        }
                    }
                    else if (state == 1)
                    {
                        switch (menuSel)
                        {
                            case OP_OPTIONS:
                                _selBarIconID = 0;
                                break;
                            
                            case OP_PROSET:
                                _selBarIconID = 1;
                                break;
                            
                            case OP_TERMINAL:
                                _selBarIconID = 2;
                                break;
                            
                            case OP_RESUME:
                                _selBarIconID = 3;
                                break;
                            
                            case OP_RESET:
                                _selBarIconID = 4;
                                break;
                            
                            case OP_LIBRARY:
                                _selBarIconID = 5;
                                break;
                            
                            case OP_GAMEINFO:
                                _selBarIconID = 10;
                                break;
                        }
                    }
                }
                
                draw_rectangle(_xview + _selBarX, _yPos - 1, _xview + _selBarX + _selBarWidth, _yPos + _selBarHeight, 0);
                
                if (_selBarIconID > -1)
                    draw_sprite(sPauseMenuIcons, _selBarIconID, _xview + _selBarX + 4, _yPos);
                
                draw_set_color(global.palette[3]);
                
                if (itemType[menuSel] == TYPE_DUAL || itemType[menuSel] == TYPE_DUAL_INT || itemType[menuSel] == TYPE_PLAYER || itemType[menuSel] == TYPE_METER || itemType[menuSel] == TYPE_DUAL_CENTER)
                {
                    var _values = itemValues[i];
                    
                    if (array_length(_values) > 1)
                    {
                        if (arrowLeftActive > 0)
                            draw_sprite(sMenuArrow, 1, LEFT_TEXT_X - 16, _yPos + 2);
                        else
                            draw_sprite(sMenuArrow, 0, LEFT_TEXT_X - 16, _yPos + 2);
                        
                        if (arrowRightActive > 0)
                            draw_sprite(sMenuArrow, 3, RIGHT_TEXT_X + 16, _yPos + 2);
                        else
                            draw_sprite(sMenuArrow, 2, RIGHT_TEXT_X + 16, _yPos + 2);
                    }
                }
            }
            else
            {
                draw_set_color(c_white);
            }
            
            if (itemType[i] == TYPE_EMPTY)
            {
                _yPos += itemHeight[i];
            }
            else if (itemType[i] == TYPE_SINGLE)
            {
                scrSetFont(global.fontTall);
                draw_text_ce(_xview + 192, _yPos, itemName[i], 4);
                _yPos += 20;
            }
            else if (itemType[i] == TYPE_SINGLE_CONFIRM)
            {
                scrSetFont(global.fontTall);
                
                if (seekingConfirmation && menuSel == i)
                {
                    draw_set_color(global.palette[9]);
                    var _values = itemValues[i];
                    draw_text_ce(_xview + 192, _yPos, _values[0], 4);
                }
                else
                {
                    draw_text_ce(_xview + 192, _yPos, itemName[i], 4);
                }
                
                _yPos += 20;
            }
            else if (itemType[i] == TYPE_DUAL || itemType[i] == TYPE_DUAL_INT)
            {
                draw_text(LEFT_TEXT_X, _yPos, itemName[i]);
                var _index = itemIndex[i];
                var _values = itemValues[i];
                draw_set_halign(fa_right);
                draw_text(RIGHT_TEXT_X, _yPos, string(_values[_index]));
                draw_set_halign(fa_left);
                _yPos += 12;
            }
            else if (itemType[i] == TYPE_DUAL_CENTER)
            {
                draw_set_halign(fa_right);
                draw_text((_xview + 192) - 8, _yPos, itemName[i]);
                var _index = itemIndex[i];
                var _values = itemValues[i];
                draw_set_halign(fa_left);
                draw_text(_xview + 192 + 8, _yPos, string(_values[_index]));
                _yPos += 12;
            }
            else if (itemType[i] == TYPE_DUAL_KEY)
            {
                scrDrawTextInput(LEFT_TEXT_X, _yPos, itemName[i], 0, 0, 0);
                var _index = itemIndex[i];
                var _values = itemValues[i];
                scrDrawKeyIcon(RIGHT_TEXT_X - global.KEY_ICON_WIDTH[_values[_index]], _yPos, _values[_index]);
                _yPos += 12;
            }
            else if (itemType[i] == TYPE_DUAL_JOY)
            {
                scrDrawTextInput(LEFT_TEXT_X, _yPos, itemName[i], 0, 0, 0);
                
                if (i == OP_FIRE1 && global.doubledUpButtons[currPlayer])
                {
                    scrDrawJoyIcon(RIGHT_TEXT_X - 16, _yPos, global.joyMap[currPlayer][4], currPlayer);
                    scrDrawJoyIcon(RIGHT_TEXT_X - 8, _yPos, global.altFire1[currPlayer], currPlayer);
                }
                else if (i == OP_FIRE2 && global.doubledUpButtons[currPlayer])
                {
                    scrDrawJoyIcon(RIGHT_TEXT_X - 16, _yPos, global.joyMap[currPlayer][5], currPlayer);
                    scrDrawJoyIcon(RIGHT_TEXT_X - 8, _yPos, global.altFire2[currPlayer], currPlayer);
                }
                else
                {
                    var _index = itemIndex[i];
                    var _values = itemValues[i];
                    scrDrawJoyIcon(RIGHT_TEXT_X - global.JOY_ICON_WIDTH[scrGetJoyIndex(_values[_index])], _yPos, _values[_index], currPlayer);
                }
                
                _yPos += 12;
            }
            else if (itemType[i] == TYPE_DUAL_DETECT)
            {
                scrDrawTextInput(LEFT_TEXT_X, _yPos, itemName[i], 0, 0, 0);
                var _index = itemIndex[i];
                var _values = itemValues[i];
                draw_set_halign(fa_right);
                draw_text(RIGHT_TEXT_X, _yPos, string(_values[_index]));
                draw_set_halign(fa_left);
                _yPos += 12;
            }
            else if (itemType[i] == TYPE_METER)
            {
                draw_text(LEFT_TEXT_X, _yPos, itemName[i]);
                var _index = itemIndex[i];
                var _values = itemValues[i];
                var _meterNum = array_length(_values) - 1;
                var _meterWidth = 3 * _meterNum;
                
                for (var j = 0; j < _meterNum; j++)
                {
                    var _color;
                    
                    if (j >= _index)
                        _color = global.palette[29];
                    else
                        _color = draw_get_color();
                    
                    draw_sprite_ext(sMenuAudioVolume, 0, (RIGHT_TEXT_X - _meterWidth) + (j * 3), _yPos, 1, 1, 0, _color, 1);
                }
                
                _yPos += 12;
            }
            else if (itemType[i] == TYPE_PLAYER)
            {
                draw_text(LEFT_TEXT_X, _yPos, itemName[i]);
                draw_set_halign(fa_right);
                draw_sprite(sMenuP1P2, itemIndex[i], RIGHT_TEXT_X - 32, TOP);
                draw_set_halign(fa_left);
                _yPos += 12;
            }
            else if (itemType[i] == TYPE_INFO_HEADER)
            {
                scrSetFont(global.fontNoShadow);
                draw_set_color(c_black);
                draw_text_bg_centered(_xview + 192, _yPos, " " + string_even(itemName[i], (i % 2) + 2) + " ", 16777215, 8, 8, false);
                scrFontDefault();
                _yPos += 12;
            }
            else if (itemType[i] == TYPE_INFO_CONTENT)
            {
                scrSetFont(global.fontNoShadow);
                draw_set_color(global.palette[8]);
                scrDrawTextCentered(string_even(itemName[i], 3), _xview, _yPos, 8, 384);
                scrFontDefault();
                _yPos += 12;
            }
        }
        
        scrFontDefault();
    }
    
    if (state == STATE_ROOT_LIBRARY || state == STATE_ROOT_GAME)
    {
        if (scrInGame())
            draw_set_color(global.palette[16]);
        
        scrDrawTextInput(_xTip, _yTip, scrStringVal("menu_tip_confirm", "[2]") + "    " + scrStringVal("menu_tip_back", "[1]"), 0, 0, 2);
    }
    
    if (state == STATE_OPTIONS)
    {
        if (scrInGame())
            draw_set_color(global.palette[16]);
        
        scrDrawTextInput(_xTip, _yTip, scrStringVal("menu_tip_confirm", "[2]") + "    " + scrStringVal("menu_tip_back", "[1]"), 0, 0, 2);
    }
    
    if (state == STATE_VIDEO)
    {
        if (!global.ON_STEAM_DECK)
        {
            if (scrInGame())
                draw_set_color(global.palette[16]);
            
            scrDrawTextInput(_xTip, _yTip, scrStringVal("menu_tip_restore_defaults", "[F]"), 0, 1, 4);
        }
        else
        {
            if (scrInGame())
                draw_set_color(global.palette[16]);
            
            scrDrawTextInput(_xTip, _yTip, scrStringVal("menu_tip_confirm", "[2]") + "    " + scrStringVal("menu_tip_back", "[1]"), 0, 0, 2);
        }
        
        if (menuSel == OP_SCALE)
        {
            draw_sprite_ext(sMenuScaleCorner, 0, _xview, _yview, 1, 1, 0, c_white, 1);
            draw_sprite_ext(sMenuScaleCorner, 0, _xview + 384, _yview, -1, 1, 0, c_white, 1);
            draw_sprite_ext(sMenuScaleCorner, 0, _xview, _yview + 216, 1, -1, 0, c_white, 1);
            draw_sprite_ext(sMenuScaleCorner, 0, _xview + 384, _yview + 216, -1, -1, 0, c_white, 1);
        }
    }
    
    if (state == STATE_AUDIO)
    {
        if (!global.ON_STEAM_DECK)
        {
            if (scrInGame())
                draw_set_color(global.palette[16]);
            
            scrDrawTextInput(_xTip, _yTip, scrStringVal("menu_tip_restore_defaults", "[F]"), 0, 1, 4);
        }
        else
        {
            if (scrInGame())
                draw_set_color(global.palette[16]);
            
            scrDrawTextInput(_xTip, _yTip, scrStringVal("menu_tip_confirm", "[2]") + "    " + scrStringVal("menu_tip_back", "[1]"), 0, 0, 2);
        }
    }
    
    if (state == STATE_KEYCONFIG)
    {
        if (!global.ON_STEAM_DECK)
        {
            if (scrInGame())
                draw_set_color(global.palette[16]);
            
            scrDrawTextInput(_xTip, _yTip - 4, scrStringVal("menu_tip_change_key", "[e]"), 0, 1, 2);
            scrDrawTextInput(_xTip, _yTip + 4, scrStringVal("menu_tip_restore_defaults", "[F]"), 0, 1, 4);
        }
        else
        {
            if (scrInGame())
                draw_set_color(global.palette[16]);
            
            scrDrawTextInput(_xTip, _yTip, scrStringVal("menu_tip_confirm", "[2]") + "    " + scrStringVal("menu_tip_back", "[1]"), 0, 0, 2);
        }
        
        if (substate == SUB_GET_KEY)
        {
            var tx = _xview + 192;
            var ty = _yview + 108;
            scrDrawMenuBorderCentered(80, 288, 48);
            scrDrawTextInput(tx, ty - 8, scrStringVal("menu_misc_key_waiting", strInput), 0, 0, 2);
        }
    }
    
    if (state == STATE_JOYCONFIG)
    {
        if (global.inputFocus == 1)
        {
            if (scrInGame())
                draw_set_color(global.palette[16]);
            
            scrDrawTextInput(_xTip, _yTip - 4, scrStringVal("menu_tip_change_button", "[e]"), 0, 1, 2);
            scrDrawTextInput(_xTip, _yTip + 4, scrStringVal("menu_tip_restore_defaults", "[F]"), 0, 1, 4);
        }
        else if (global.inputFocus == 2)
        {
            if (scrInGame())
                draw_set_color(global.palette[16]);
            
            var _len = string_length(scrString("menu_tip_restore_joy_defaults"));
            
            if (player < 0 || player > 1)
                draw_text_with_sprites(_xTip - floor((8 * _len) / 2), _yTip, scrString("menu_tip_restore_joy_defaults"), global.JOY_TYPE_SPRITE[global.joyType[0]], 8, global.JOY_TYPE_SPRITE[global.joyType[0]], 9);
            else
                draw_text_with_sprites(_xTip - floor((8 * _len) / 2), _yTip, scrString("menu_tip_restore_joy_defaults"), global.JOY_TYPE_SPRITE[global.joyType[player]], 8, global.JOY_TYPE_SPRITE[global.joyType[player]], 9);
        }
        else
        {
            if (scrInGame())
                draw_set_color(global.palette[16]);
            
            scrDrawTextInput(_xTip, _yTip, scrStringVal("menu_tip_confirm", "[2]") + "    " + scrStringVal("menu_tip_back", "[1]"), 0, 0, 2);
        }
        
        if (substate == SUB_GET_JOY)
        {
            var tx = _xview + 192;
            var ty = _yview + 108;
            scrDrawMenuBorderCentered(80, 288, 48);
            scrDrawTextInput(tx, ty - 8, scrStringVal("menu_misc_joy_waiting", strInput), 0, 0, 2);
        }
        
        if (substate == SUB_GET_SLOT)
        {
            scrDrawMenuBorderCentered(72, 288, 72);
            var str = string_line_breaks(strInput, 32, 3);
            
            for (var i = 0; i < 3; i++)
                draw_text_ce(_xview + 192, _yview + 88 + (16 * i), str[i], 2);
        }
    }
    
    if (state == STATE_BUTTON_LAYOUT)
    {
        if (scrInGame())
            draw_set_color(global.palette[16]);
        
        scrDrawTextInput(_xTip, _yTip, scrStringVal("menu_tip_confirm", "[2]") + "    " + scrStringVal("menu_tip_back", "[1]"), 0, 0, 2);
    }
    
    if (state == STATE_MILESTONES)
    {
        var MILES_GAP = 32;
        var MILES_TOP = TOP;
        var MILES_LEFT = LEFT_TEXT_X + 8;
        var _achIconsStartFrame = 35;
        
        for (var i = 0; i < MILESTONES_PER_PAGE; i++)
        {
            var currAchID = (milestonesPage * MILESTONES_PER_PAGE) + i;
            
            if (currAchID >= 0 && currAchID < global.ACH_TOTAL)
            {
                if (scrHasAch(currAchID))
                    draw_sprite(sAchIcons, _achIconsStartFrame + currAchID, MILES_LEFT, MILES_TOP + (i * MILES_GAP));
                else
                    draw_sprite(sAchIcons, (_achIconsStartFrame + currAchID) - global.ACH_TOTAL, MILES_LEFT, MILES_TOP + (i * MILES_GAP));
                
                if (scrHasAch(currAchID))
                    draw_set_color(global.palette[10]);
                else
                    draw_set_color(global.palette[31]);
                
                if (global.language != global.LANG_JAPANESE)
                    draw_rectangle(MILES_LEFT + 48, MILES_TOP + (i * MILES_GAP), MILES_LEFT + 48 + 136, MILES_TOP + (i * MILES_GAP) + 7, false);
                else
                    draw_rectangle(MILES_LEFT + 47, MILES_TOP + (i * MILES_GAP), MILES_LEFT + 48 + 136, MILES_TOP + (i * MILES_GAP) + 7, false);
                
                draw_set_color(c_black);
                scrSetFont(global.fontNoShadow);
                draw_text(MILES_LEFT + 48, MILES_TOP + (i * MILES_GAP), global.achName[currAchID]);
                
                if (scrHasAch(currAchID))
                    draw_set_colour(global.palette[0]);
                else
                    draw_set_colour(global.palette[29]);
                
                scrSetFont(global.fontThinOutline);
                draw_text_ext(MILES_LEFT + 48, MILES_TOP + (i * MILES_GAP) + 9, global.achDesc[currAchID], 8, 136);
                scrFontDefault();
            }
        }
        
        draw_set_color(c_white);
        draw_text_centered(_xTip, _yTip, scrStringVal("menu_misc_attained", milestonesAchieved, global.ACH_TOTAL), 8);
    }
    
    if (state == STATE_GAMEINFO)
    {
        var _infoY = 0;
        
        for (var i = 0; i <= (array_length(ctrlContent) - 1); i++)
        {
            scrDrawTextInput(LEFT_TEXT_X, TOP + _infoY, ctrlContent[i], player, 0, 0);
            _infoY += 8;
        }
    }
    
    if (state == STATE_PROFILESET)
        scrDrawTextInput(_xTip, _yTip, scrStringVal("menu_tip_confirm", "[2]") + "    " + scrStringVal("menu_tip_back", "[1]"), 0, 0, 2);
    
    if (state == STATE_NAME)
    {
        if (global.language == global.LANG_JAPANESE)
        {
            scrDrawMenuBorderCentered(32, MENU_WIDTH + 8, MENU_HEIGHT);
            scrSetFont(global.fontTall);
            draw_text(_xview + 104, _yview + 48, global.currFileName);
            
            if ((floor(stateCounter / 12) % 2) == 0 && string_length(global.currFileName) < global.MAX_PROFILE_NAME_LENGTH)
                draw_sprite(sTerminalSpecialChars, 3, _xview + 104 + (8 * string_length(global.currFileName)), _yview + 48);
            
            var tx = 104;
            var ty = 72;
            var charSpaceH = 16;
            
            if (nameSelJpMode == 0)
            {
                draw_text(_xview + tx, _yview + ty, "A☐B☐C☐D☐E☐F☐G☐H☐I☐J☐K☐L");
                draw_text(_xview + tx, _yview + ty + 16, "M☐N☐O☐P☐Q☐R☐S☐T☐U☐V☐W☐X");
                draw_text(_xview + tx, _yview + ty + 32, "Y☐Z☐0☐1☐2☐3☐4☐5☐6☐7☐8☐9");
                draw_text(_xview + tx, _yview + ty + 88, "～☐?☐!☐☐☐☐☐☐☐☐☐☐☐かな");
            }
            else if (nameSelJpMode == 2)
            {
                draw_text(_xview + tx, _yview + ty, "ア☐カ☐サ☐タ☐ナ☐ハ☐マ☐ヤ☐ラ☐ワ☐ァ☐ッ");
                draw_text(_xview + tx, _yview + ty + 16, "イ☐キ☐シ☐チ☐ニ☐ヒ☐ミ☐☐☐リ☐☐☐ィ");
                draw_text(_xview + tx, _yview + ty + 32, "ウ☐ク☐ス☐ツ☐ヌ☐フ☐ム☐ユ☐ル☐ヲ☐ゥ☐ャ");
                draw_text(_xview + tx, _yview + ty + 48, "エ☐ケ☐セ☐テ☐ネ☐ヘ☐メ☐☐☐レ☐☐☐ェ☐ュ");
                draw_text(_xview + tx, _yview + ty + 64, "オ☐コ☐ソ☐ト☐ノ☐ホ☐モ☐ヨ☐ロ☐ン☐ォ☐ョ");
                draw_text(_xview + tx, _yview + ty + 88, "～☐？☐！☐゛☐゜☐☐☐☐☐☐☐AB");
            }
            else
            {
                draw_text(_xview + tx, _yview + ty, "あ☐か☐さ☐た☐な☐は☐ま☐や☐ら☐わ☐ぁ☐っ");
                draw_text(_xview + tx, _yview + ty + 16, "い☐き☐し☐ち☐に☐ひ☐み☐☐☐り☐☐☐ぃ");
                draw_text(_xview + tx, _yview + ty + 32, "う☐く☐す☐つ☐ぬ☐ふ☐む☐ゆ☐る☐を☐ぅ☐ゃ");
                draw_text(_xview + tx, _yview + ty + 48, "え☐け☐せ☐て☐ね☐へ☐め☐☐☐れ☐☐☐ぇ☐ゅ");
                draw_text(_xview + tx, _yview + ty + 64, "お☐こ☐そ☐と☐の☐ほ☐も☐よ☐ろ☐ん☐ぉ☐ょ");
                draw_text(_xview + tx, _yview + ty + 88, "～☐？☐！☐゛☐゜☐☐☐☐☐☐☐カナ");
            }
            
            draw_sprite(sTerminalSpecialChars, 0, _xview + tx + 160, _yview + ty + 88);
            draw_sprite(sTerminalSpecialChars, 2, _xview + tx + 160 + 16, _yview + ty + 88);
            
            if (nameSelY > 4)
                draw_sprite(sMenuHand, 0, ((_xview + tx) - 24) + (charSpaceH * nameSelX) + 2, _yview + ty + 8 + (16 * nameSelY));
            else
                draw_sprite(sMenuHand, 0, ((_xview + tx) - 24) + (charSpaceH * nameSelX) + 2, _yview + ty + 1 + (16 * nameSelY));
        }
        else
        {
            scrSetFont(global.fontTall);
            draw_text(_xview + 104, _yview + 48, global.currFileName);
            
            if ((floor(stateCounter / 12) % 2) == 0 && string_length(global.currFileName) < global.MAX_PROFILE_NAME_LENGTH)
                draw_sprite(sTerminalSpecialChars, 3, _xview + 104 + (8 * string_length(global.currFileName)), _yview + 48);
            
            var tx = 104;
            var ty = 88;
            var charSpaceH = 24;
            
            for (var i = 0; i < 8; i++)
            {
                for (var j = 0; j < 5; j++)
                {
                    var ii = i + (j * 8);
                    var _x = _xview + tx + (charSpaceH * i);
                    var _y = _yview + ty + (16 * j);
                    
                    if (ii == 39)
                    {
                        draw_sprite(sTerminalSpecialChars, 2, _x, _y);
                    }
                    else if (ii == 38)
                    {
                        draw_sprite(sTerminalSpecialChars, 0, _x, _y);
                    }
                    else if (ii == 36)
                    {
                        draw_sprite(sTerminalSpecialChars, 4, _x, _y);
                    }
                    else
                    {
                        var currChar = 0;
                        
                        if (ii == 37)
                            currChar = "!";
                        else if (ii > 25)
                            currChar = chr(22 + ii);
                        else
                            currChar = chr(65 + ii);
                        
                        draw_text(_x, _y, currChar);
                    }
                }
            }
            
            draw_sprite(sMenuHand, 0, ((_xview + tx) - 24) + (charSpaceH * nameSelX), _yview + ty + 1 + (16 * nameSelY));
        }
        
        scrFontDefault();
        scrDrawTextInput(_xTip, _yTip, scrStringVal("menu_tip_cancel", "[1]"), 0, 0, 2);
    }
}

if (state == STATE_TERMINAL)
{
    scrFillScreen(0);
    draw_sprite(sTermBG, 0, _xview, _yview);
    scrSetFont(global.fontTall);
    draw_set_color(c_white);
    scrStringDrawCE(_xview + 192, _yview + 16, "term_title", 4);
    scrFontDefault();
    
    if (!drawMemory)
    {
        for (var i = 0; i < TERM_LINES; i++)
        {
            var _currLine = string_replace_all(termOutput[i], " ", ".");
            draw_text(_xview + 256, _yview + 56 + (8 * i), _currLine);
        }
        
        if (drawLegIcon && substate == SUB_ENTER)
        {
            draw_sprite(sFontAscii, 0, _xview + 256 + 40, _yview + 56 + 24);
            draw_sprite(sFontAscii, 1, _xview + 256 + 48, _yview + 56 + 24);
            draw_sprite(sFontAscii, 2, _xview + 256 + 40, _yview + 56 + 32);
            draw_sprite(sFontAscii, 3, _xview + 256 + 48, _yview + 56 + 32);
        }
        
        if (drawPuzzle && substate == SUB_ENTER)
            draw_sprite(sTerminalUFOClue, 0, _xview + 256 + 8, _yview + 56 + 32);
    }
    else
    {
        var _startLine = 0;
        var _x = _xview + 256;
        var _y = _yview + 56;
        
        if (pageNum == 0)
        {
            _startLine = 1;
            
            if (scrInGame())
            {
                if (global.currGameID == 49 && global.cheatID == 3)
                    draw_text(_x, _y, "[ " + scrStringManual("game_internal_name_color_racer", 0) + scrString("term_info_file_extension") + " ]");
                else if (global.currGameID == 3 && global.cheatID == 2)
                    draw_text(_x, _y, "[ " + scrStringManual("game_internal_name_hover", 0) + scrString("term_info_file_extension") + " ]");
                else if (global.currGameID == 35 && global.cheatID == 3)
                    draw_text(_x, _y, "[ " + scrStringManual("game_internal_name_godsblood", 0) + scrString("term_info_file_extension") + " ]");
                else
                    draw_text(_x, _y, "[ " + scrStringManual("game_internal_name_" + string(global.currGameID), 0) + scrString("term_info_file_extension") + " ]");
            }
            else
            {
                draw_text(_x, _y, "[ " + scrStringManual("game_internal_name_0", 0) + scrString("term_info_file_extension") + " ]");
            }
        }
        
        var _currPage = memoryOutput[pageNum];
        
        if (instance_exists(_currPage))
        {
            for (var i = 0; i < TERM_LINE_LENGTH; i++)
            {
                for (var j = _startLine; j < TERM_LINES; j++)
                {
                    draw_sprite(sFontAscii, _currPage.content[i][j], _x + (8 * i), _y + (8 * j));
                    
                    if (_currPage.overlay[i][j] != "")
                        draw_text_bg(_x + (8 * i), _y + (8 * j), _currPage.overlay[i][j], 0, 8, 8, false, false);
                }
            }
        }
    }
    
    var tx = 64;
    var ty = 64;
    var codeDisp = termCode;
    
    if (termCodeCurrChar < termCodeLen)
    {
        codeDisp = string_delete(codeDisp, termCodeCurrChar + 1, 1);
        codeDisp = string_insert("*", codeDisp, termCodeCurrChar + 1);
    }
    
    var codeDispFull = string_copy(codeDisp, 1, 4) + "-" + string_copy(codeDisp, 5, 4);
    codeDispFull = string_replace_all(codeDispFull, " ", "_");
    scrSetFont(global.fontTall);
    draw_text(_xview + tx, _yview + ty, codeDispFull);
    var pilotImg = 0;
    
    if (substate == SUB_RESULT_ERROR)
        pilotImg = 3;
    else if (substate == SUB_RESULT_GOOD)
        pilotImg = 2;
    
    draw_sprite(sTermPilot, pilotImg, (_xview + tx) - 40, _yview + ty);
    tx = 32;
    ty = 112;
    var charSpaceH = 24;
    
    for (var i = 0; i < 8; i++)
    {
        for (var j = 0; j < 5; j++)
        {
            var ii = i + (j * 8);
            
            if (ii == 39)
            {
                draw_sprite(sTerminalSpecialChars, 1, _xview + tx + (charSpaceH * i), _yview + ty + (16 * j));
            }
            else if (ii == 38)
            {
                draw_sprite(sTerminalSpecialChars, 0, _xview + tx + (charSpaceH * i), _yview + ty + (16 * j));
            }
            else
            {
                var currChar = 0;
                
                if (ii == 37)
                    currChar = "!";
                else if (ii == 36)
                    currChar = "?";
                else if (ii > 25)
                    currChar = chr(22 + ii);
                else
                    currChar = chr(65 + ii);
                
                draw_text(_xview + tx + (charSpaceH * i), _yview + ty + (16 * j), currChar);
            }
        }
    }
    
    if (substate == SUB_ENTER)
        draw_sprite(sMenuHand, 0, ((_xview + tx) - 24) + (charSpaceH * termSelX), _yview + ty + 1 + (16 * termSelY));
}
