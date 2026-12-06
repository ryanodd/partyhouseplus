function scr07_GameEnd()
{
    if (substate == 0)
    {
        if (verify(oGame))
        {
            if (oGame.fadeIn)
            {
                set_view(3456, 0);
                substate = 1;
            }
        }
    }
    else if (substate == 1)
    {
        set_view(2688, 1344);
        scrSaveGame(0);
        var _percent = scr07_CalculateCompletionPercentage();
        var _cherry_win = _percent[2] >= 100;
        var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
        
        with (obj)
        {
            if (_cherry_win)
            {
                scrWin(global.CHERRY_WIN);
                image = s07_cutEndCherry;
                imageEnd = 4;
                imageLen[0] = 1;
                imageLen[1] = 1;
                imageLen[2] = 1;
                imageLen[3] = 1;
                autoPlay = true;
                var _str = scrStringSplit("game_outro_1_cherry", 42, 3);
                str1[0] = _str[0];
                str2[0] = _str[1];
                str3[0] = _str[2];
                _str = scrStringSplit("game_outro_2_cherry", 42, 3);
                str1[1] = _str[0];
                str2[1] = _str[1];
                str3[1] = _str[2];
                _str = scrStringSplit("game_outro_3_cherry", 42, 3);
                str1[2] = _str[0];
                str2[2] = _str[1];
                str3[2] = _str[2];
                _str = scrStringSplit("game_outro_4_cherry", 42, 3);
                str1[3] = _str[0];
                str2[3] = _str[1];
                str3[3] = _str[2];
            }
            else
            {
                scrWin(global.GOLD_WIN);
                image = s07_cutEndGold;
                imageEnd = 3;
                imageLen[0] = 1;
                imageLen[1] = 1;
                imageLen[2] = 1;
                autoPlay = true;
                var _str = scrStringSplit("game_outro_1_gold", 42, 3);
                str1[0] = _str[0];
                str2[0] = _str[1];
                str3[0] = _str[2];
                _str = scrStringSplit("game_outro_2_gold", 42, 3);
                str1[1] = _str[0];
                str2[1] = _str[1];
                str3[1] = _str[2];
                _str = scrStringSplit("game_outro_3_gold", 42, 3);
                str1[2] = _str[0];
                str2[2] = _str[1];
                str3[2] = _str[2];
            }
        }
        
        substate += 1;
    }
    else if (substate == 2)
    {
        if (!instance_exists(oDCut))
        {
            scrBGM(bgm07_intro);
            var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
            
            with (obj)
            {
                style = 2;
                scrollX = 192;
                scrollLines = 35;
                scrollMax = 35;
                scrollCentered = true;
                scrollSpeed = 0.2;
                var n = 0;
                
                for (var i = 0; i < scrollLines; i++)
                {
                    strScroll[n] = scrStringManual("game_credits_7_" + string(n + 1), 0);
                    strScroll[n] = string_even(strScroll[n], 3);
                    n++;
                }
            }
            
            substate += 1;
        }
        else
        {
            var _scene = 0;
            
            with (oDCut)
                _scene = currText;
            
            with (oTextBox)
            {
                if (soundText == -1)
                {
                    var _percent = scr07_CalculateCompletionPercentage();
                    var _cherry_win = _percent[2] >= 100;
                    
                    if (_cherry_win)
                    {
                        switch (_scene)
                        {
                            case 1:
                                soundText = sfx_text_loop08;
                                break;
                            
                            case 2:
                                soundText = sfx_text_loop17;
                                break;
                            
                            case 3:
                                soundText = sfx_text_loop08;
                                break;
                            
                            default:
                                soundText = sfx_text_loop00b;
                                break;
                        }
                        
                        scrSfxLoop(soundText, soundTextPriority);
                    }
                    else
                    {
                        switch (_scene)
                        {
                            case 1:
                                soundText = sfx_text_loop08;
                                break;
                            
                            case 2:
                                soundText = sfx_text_loop08;
                                break;
                            
                            default:
                                soundText = sfx_text_loop00b;
                                break;
                        }
                        
                        scrSfxLoop(soundText, soundTextPriority);
                    }
                }
            }
        }
    }
    else if (substate == 3)
    {
        if (!instance_exists(oDCut))
        {
            substate += 1;
            miscCount = 60;
        }
    }
    else if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        scrExitToTitleScreen();
        instance_destroy();
    }
}
