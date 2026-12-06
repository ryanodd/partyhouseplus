if (state == -99)
{
    if (activeInput)
    {
        scrGetInput(0);
        
        if (!bgmTrig)
        {
            scrBGM(bgm27_stingLose, false);
            bgmTrig = true;
        }
        
        if (fire2pressed)
            scr27_ExitToTitleScreen();
    }
}
else if (state == 200)
{
    if (substate == 0)
    {
        set_xview(camera_get_view_x(view_get_camera(0)) + 384);
        
        with (o27_PlayerHappy)
        {
            x += 384;
            sprite_index = s27_Player;
            state = 1;
            alarm[0] = 20;
        }
        
        with (o27_WitchMad)
            x += 384;
        
        with (o27_BG)
            instance_destroy();
        
        with (o27_bgFloor)
            instance_destroy();
        
        substate += 1;
    }
    else if (substate == 2)
    {
        if (miscCount > 0)
            miscCount -= 1;
        else
            substate += 1;
    }
    else if (substate == 3)
    {
        scrBGM(bgm27_end);
        scrDrawTextBoxOpenedSplit(scrString("ending_1"));
        
        with (oTextBox)
        {
            fontType = 1;
            drawBorder = false;
            alignCenter = true;
            autoClose = true;
        }
        
        substate += 1;
    }
    else if (substate == 4)
    {
        if (!instance_exists(oTextBox))
        {
            scrDrawTextBoxOpenedSplit(scrString("ending_2"));
            
            with (oTextBox)
            {
                fontType = 1;
                drawBorder = false;
                alignCenter = true;
                autoClose = true;
            }
            
            substate += 1;
        }
    }
    else if (substate == 5)
    {
        if (!instance_exists(oTextBox))
        {
            scrDrawTextBoxOpenedSplit(scrString("ending_3"));
            
            with (oTextBox)
            {
                fontType = 1;
                drawBorder = false;
                alignCenter = true;
                autoClose = true;
            }
            
            substate += 1;
        }
    }
    else if (substate == 6)
    {
        if (!instance_exists(oTextBox))
        {
            scrDrawTextBoxOpenedSplit(scrString("ending_4"));
            
            with (oTextBox)
            {
                fontType = 1;
                drawBorder = false;
                alignCenter = true;
                autoClose = true;
            }
            
            with (o27_PlayerHappy)
                state = 4;
            
            substate += 1;
        }
    }
    else if (substate == 8)
    {
        if (!instance_exists(oTextBox))
        {
            if (miscCount > 0)
            {
                miscCount -= 1;
            }
            else
            {
                obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
                
                with (obj)
                {
                    style = 3;
                    fontType = 1;
                    fontHeight = 16;
                    scrollLines = 25;
                    scrollMax = scrollLines;
                    textLingerTime = 360;
                    
                    for (var n = 0; n < scrollLines; n++)
                    {
                        strScroll[n] = scrStringManual("game_credits_27_" + string(n + 1), 0);
                        strScroll[n] = string_even(strScroll[n], 3);
                    }
                }
                
                substate += 1;
            }
        }
    }
    else if (substate == 9)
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
            scr27_ExitToTitleScreen();
    }
}
else if (state == -2)
{
    scrGetInput(0);
    
    if (substate == 0)
    {
        with (o27_Player)
        {
            deltaX = walkSpeed;
            deltaY = 0;
        }
        
        substate += 1;
    }
    else if (substate == 1)
    {
        with (o27_Player)
        {
            var _tutStop = instance_place(x, y, o27__tutStop);
            
            if (moveTimer == 0 && verify(_tutStop))
            {
                with (_tutStop)
                    instance_destroy();
                
                other.substate += 1;
                other.miscCount = 280;
                other.tutFreeze = true;
            }
        }
    }
    else if (substate == 2)
    {
        if (miscCount > 0)
        {
            miscCount -= 1;
        }
        else
        {
            with (o27_Player)
                dirChoice = 270;
            
            tutFreeze = false;
            substate += 1;
        }
    }
    else if (substate == 3)
    {
        with (o27_Player)
        {
            var _tutStop = instance_place(x, y, o27__tutStop);
            
            if (moveTimer == 0 && verify(_tutStop))
            {
                with (_tutStop)
                    instance_destroy();
                
                other.substate += 2;
                other.miscCount = 280;
                dirChoice = 180;
            }
        }
    }
    else if (substate == 5)
    {
        with (o27_Player)
        {
            var _tutStop = instance_place(x, y, o27__tutStop);
            
            if (moveTimer == 0 && verify(_tutStop))
            {
                with (_tutStop)
                    instance_destroy();
                
                other.substate += 1;
                other.miscCount = 280;
                other.tutFreeze = true;
            }
        }
    }
    else if (substate == 6)
    {
        if (miscCount > 0)
        {
            miscCount -= 1;
        }
        else
        {
            with (o27_Player)
                event_perform(ev_other, ev_user0);
            
            tutFreeze = false;
            substate += 1;
        }
    }
    else if (substate == 7)
    {
        with (o27_Player)
        {
            var _tutStop = instance_place(x, y, o27__tutStop);
            
            if (moveTimer == 0 && verify(_tutStop))
            {
                with (_tutStop)
                    instance_destroy();
                
                other.substate += 1;
                other.miscCount = 280;
                other.tutFreeze = true;
                instance_create(112, 112, o27__Follower);
                instance_create(112, 96, o27__Follower);
                instance_create(112, 80, o27__Follower);
                instance_create(112, 64, o27__Follower);
                instance_create(112, 48, o27__tutStop);
                instance_create(208, 48, o27__tutStop);
                instance_create(0, 0, o27_FloorGenTut2);
            }
        }
    }
    else if (substate == 8)
    {
        if (miscCount > 0)
        {
            miscCount -= 1;
        }
        else
        {
            with (o27_Player)
                dirChoice = 90;
            
            tutFreeze = false;
            substate += 1;
        }
    }
    else if (substate == 9)
    {
        with (o27_Player)
        {
            var _tutStop = instance_place(x, y, o27__tutStop);
            
            if (moveTimer == 0 && verify(_tutStop))
            {
                with (_tutStop)
                    instance_destroy();
                
                other.substate += 1;
                other.miscCount = 280;
                other.tutFreeze = true;
            }
        }
    }
    else if (substate == 10)
    {
        if (miscCount > 0)
        {
            miscCount -= 1;
        }
        else
        {
            tutFreeze = false;
            substate += 1;
        }
    }
    else if (substate == 11)
    {
        with (o27_Player)
        {
            var _tutStop = instance_place(x, y, o27__tutStop);
            
            if (moveTimer == 0 && verify(_tutStop))
            {
                with (_tutStop)
                    instance_destroy();
                
                other.substate += 2;
                other.miscCount = 280;
                dirChoice = 0;
            }
        }
    }
    else if (substate == 13)
    {
        with (o27_Player)
        {
            var _tutStop = instance_place(x, y, o27__tutStop);
            
            if (moveTimer == 0 && verify(_tutStop))
            {
                with (_tutStop)
                    instance_destroy();
                
                other.substate += 1;
                other.miscCount = 280;
            }
        }
    }
    else if (substate == 14)
    {
        with (o27_Player)
            event_perform(ev_other, ev_user0);
        
        instance_create(256, 48, o27__tutStop);
        instance_create(256, 96, o27__tutStop);
        instance_create(256, 112, o27__Potion);
        substate += 1;
    }
    else if (substate == 15)
    {
        with (o27_Player)
        {
            var _tutStop = instance_place(x, y, o27__tutStop);
            
            if (moveTimer == 0 && verify(_tutStop))
            {
                with (_tutStop)
                    instance_destroy();
                
                other.substate += 2;
                other.miscCount = 280;
                dirChoice = 270;
            }
        }
    }
    else if (substate == 17)
    {
        with (o27_Player)
        {
            var _tutStop = instance_place(x, y, o27__tutStop);
            
            if (moveTimer == 0 && verify(_tutStop))
            {
                with (_tutStop)
                    instance_destroy();
                
                other.substate += 1;
                other.miscCount = 280;
                other.tutFreeze = true;
            }
        }
    }
    else if (substate == 18)
    {
        if (miscCount > 0)
        {
            miscCount -= 1;
        }
        else
        {
            tutFreeze = false;
            substate += 1;
        }
    }
    else if (substate == 19)
    {
        with (o27_Player)
        {
            var _tutStop = instance_place(x, y, o27__tutStop);
            
            if (moveTimer == 0 && verify(_tutStop))
            {
                with (_tutStop)
                    instance_destroy();
                
                other.substate += 1;
                other.miscCount = 280;
                other.tutFreeze = true;
            }
        }
    }
    else if (substate == 20)
    {
        if (miscCount > 0)
            miscCount -= 1;
        else
            scrExitToTitleScreen();
    }
}

if (state == 0)
    metaCounter++;
