if (!instance_exists(oGame))
    exit;

if (soldOutCount > 0)
    soldOutCount -= 1;

if (notEnoughCount > 0)
    notEnoughCount -= 1;

if (!introSoundTrig)
{
    scrSfx(sfx_polyDrop00, 89);
    introSoundTrig = true;
}

if (state == -99)
{
    if (activeInput)
    {
        if (global.attractMode)
        {
            scrExitToTitleScreen();
            exit;
        }
        
        scrGetInput(0);
        
        if (fire2pressed)
            room_restart();
    }
}
else if (state == -2)
{
    if (substate == 1)
    {
        scrBGM(bgm00_alpha_intro);
        obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
        
        with (obj)
        {
            fontType = 1;
            fontHeight = 16;
            style = 2;
            scrollX = 192;
            skippable = true;
            scrollCentered = true;
            strScroll = scrStringSplit("intro", 37, 0);
            scrollLines = array_length(strScroll);
            scrollMax = scrollLines;
            
            for (var i = 0; i < scrollLines; i++)
                strScroll[i] = string_even(strScroll[i], 1);
        }
        
        substate += 1;
    }
    else if (substate == 2)
    {
        if (!instance_exists(oDCut))
        {
            scrBGM(bgm00_alpha_stingStart, false);
            instance_create(x, y, oTextBlink);
            
            with (oTextBlink)
                str = scrStringExt("time_to_climb", "*", 44, 2);
            
            substate += 1;
            miscCount = 10;
        }
    }
    else if (substate == 3)
    {
        if (!instance_exists(oTextBlink))
        {
            if (miscCount > 0)
            {
                miscCount -= 1;
            }
            else
            {
                state = -1;
                substate = 0;
                global.g15_QuickRestart = true;
                set_yview(room_height - 216);
                activeInput = false;
            }
        }
    }
}
else if (state == -1)
{
    if (!instance_exists(o15_RoomGen))
    {
        scrBGM(bgm15_stage01);
        scrDeactivateRegion(384, 0, room_width - 384, room_height, true, true);
        state = 0;
    }
}
else if (state == 4)
{
    if (notEnoughCount == 0 && soldOutCount == 0)
        scrGetInput(0);
    
    if (substate == 0)
    {
        if (fire2pressed)
        {
            scrSfx(sfx_navi01, 50);
            sel = 0;
            substate += 1;
            miscCount = 30;
        }
    }
    else if (substate == 1)
    {
        if (pressLeft || pressRight || pressUp || pressDown)
            scrSfx(sfx_navi01, 50);
        
        if (pressLeft)
        {
            sel -= 1;
        }
        else if (pressRight)
        {
            sel += 1;
        }
        else if (pressUp || pressDown)
        {
            if (sel == 10)
                sel = 0;
            else
                sel = 10;
        }
        
        if (sel != 10)
        {
            if (sel < 0)
                sel = 2;
            else if (sel > 2)
                sel = 0;
        }
        
        if (fire1pressed)
        {
            if (sel != 10)
                scrSfx(sfx_navi01, 50);
            
            sel = 10;
        }
        
        if (fire2pressed)
        {
            scrInputClear();
            
            if (sel < 10)
            {
                var selItem = sel + ((level - 1) * 3);
                
                if (shopBought[selItem] == 0)
                {
                    if (coins >= shopPrices[selItem])
                    {
                        scrSfx(sfx_special00, 55);
                        coins -= shopPrices[selItem];
                        shopBought[selItem] = 1;
                        
                        if (shopItems[selItem] < 2)
                        {
                            iRecov += 1;
                            itemsEverBought[0] = true;
                        }
                        else if (shopItems[selItem] < 4)
                        {
                            iGun += 1;
                            itemsEverBought[1] = true;
                        }
                        else if (shopItems[selItem] < 6)
                        {
                            iFoot += 1;
                            itemsEverBought[2] = true;
                        }
                        else if (shopItems[selItem] == 6)
                        {
                            iMagnet += 1;
                            itemsEverBought[3] = true;
                        }
                        else if (shopItems[selItem] == 7)
                        {
                            iLightning += 1;
                            itemsEverBought[4] = true;
                        }
                        else if (shopItems[selItem] == 8)
                        {
                            iJump += 1;
                            itemsEverBought[5] = true;
                        }
                    }
                    else
                    {
                        scrSfx(sfx_nope01, 55);
                        notEnoughCount = 90;
                    }
                    
                    metaTrigger = 0;
                }
                else
                {
                    scrSfx(sfx_nope01, 55);
                    soldOutCount = 90;
                    metaTrigger++;
                }
            }
            else
            {
                scrSfx(sfx_bye00, 60);
                substate += 1;
                miscCount = 10;
                metaTrigger = 0;
            }
        }
    }
    else if (substate == 2)
    {
        if (miscCount > 0)
        {
            miscCount -= 1;
        }
        else if (fire2pressed)
        {
            muteBGM();
            scrSfx(sfx_transition00, 80);
            oGame.fadeOut = true;
            o15_Game.state = 5;
        }
    }
}
else if (state == 10)
{
    if (substate == 0)
    {
        if (oGame.fadeIn)
        {
            set_view(1152, 0);
            miscCount = 60;
            substate += 1;
        }
    }
    else if (substate == 1)
    {
        if (miscCount > 0)
        {
            miscCount -= 1;
        }
        else
        {
            if (ending == 0)
                scrDrawTextBoxOpenedSplit(scrString("gold_ending_1"));
            else
                scrDrawTextBoxOpenedSplit(scrString("cherry_ending_1"));
            
            with (oTextBox)
            {
                drawBorder = false;
                alignCenter = true;
                autoClose = true;
            }
            
            substate += 1;
        }
    }
    else if (substate == 2)
    {
        if (!instance_exists(oTextBox))
        {
            if (ending == 0)
                scrDrawTextBoxOpenedSplit(scrString("gold_ending_2"));
            else
                scrDrawTextBoxOpenedSplit(scrString("cherry_ending_2"));
            
            with (oTextBox)
            {
                drawBorder = false;
                alignCenter = true;
                autoClose = true;
            }
            
            miscCount = 120;
            substate += 1;
        }
    }
    else if (substate == 3)
    {
        if (!instance_exists(oTextBox))
        {
            with (o15_EndingBG)
            {
                if (image_speed == 0)
                    image_speed = 0.01;
            }
            
            if (miscCount > 0)
            {
                miscCount -= 1;
            }
            else if (!instance_exists(o15_EndingBG))
            {
                obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
                
                with (obj)
                {
                    style = 2;
                    scrollX = 216;
                    scrollLines = 29;
                    
                    for (var n = 0; n < scrollLines; n++)
                        strScroll[n] = scrStringManual("game_credits_15_" + string(n + 1), 0);
                }
                
                substate += 1;
            }
        }
    }
    else if (substate == 4)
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
        scrGetInput(0);
        
        if (fire2pressed)
            scrExitToTitleScreen();
    }
}
else if (state == 100)
{
    if (activeInput)
    {
        scrGetInput(0);
        
        if (fire2pressed)
            scrExitToTitleScreen();
    }
}

if (state >= 0 && state < 4)
{
    var _yv = camera_get_view_y(view_get_camera(0));
    
    with (o15_CavianFeather)
    {
        if (y > ((_yv + 216) - 16))
            instance_destroy();
    }
}
