if (substate == 0)
{
    if (!oGame.fadeIn)
    {
        scrDrawTextBoxSplit(party[0].name + scrString("ending_01"));
        substate += 1;
        var cherry = true;
        
        for (i = 0; i < numPlayers; i++)
        {
            if (party[i].hp < 1)
            {
                cherry = false;
                break;
            }
        }
        
        if (cherry)
            scrWin(global.CHERRY_WIN);
        else
            scrWin(global.GOLD_WIN);
    }
}
else if (substate == 1)
{
    if (!instance_exists(oTextBox))
    {
        scrDrawTextBoxOpenedSplit(party[0].name + scrString("ending_02"));
        substate += 1;
    }
}
else if (substate == 2)
{
    if (!instance_exists(oTextBox))
    {
        scrDrawTextBoxOpenedSplit(party[0].name + scrString("ending_03"));
        substate += 1;
    }
}
else if (substate == 3)
{
    if (!instance_exists(oTextBox))
    {
        scr12_BGM(true);
        
        if (party[1] != -4)
        {
            if (party[0].type == PTYPE_DOG)
                scrDrawTextBoxOpenedSplit(party[1].name + scrStringVal("ending_04b", party[0].name));
            else
                scrDrawTextBoxOpenedSplit(party[1].name + scrString("ending_04"));
        }
        else
        {
            scrDrawTextBoxOpenedSplit(party[0].name + scrString("ending_04"));
        }
        
        shakeCount = 1;
        substate += 1;
    }
}
else if (substate == 4)
{
    if (!instance_exists(oTextBox))
    {
        oGame.fadeOut = true;
        substate += 1;
    }
}
else if (substate == 5)
{
    if (oGame.fadeIn)
    {
        room_goto(rm12_CowboysEnd);
        substate += 1;
        shakeCount = 0;
    }
}
else if (substate == 6)
{
    set_view(928, 1072);
    
    if (!oGame.fadeIn)
        substate += 1;
}
else if (substate == 8)
{
    if (oGame.fadeIn)
    {
        set_view(1056, 360);
        miscCount = 20;
        substate += 1;
    }
}
else if (substate == 9)
{
    if (!oGame.fadeIn)
    {
        if (camera_get_view_y(view_get_camera(0)) > 0)
        {
            if (miscCount > 0)
            {
                miscCount -= 1;
            }
            else
            {
                set_yview(camera_get_view_y(view_get_camera(0)) - 1);
                miscCount = 0;
            }
        }
        else
        {
            scrDrawTextBoxOpenedSplit(scrString("ending_05"));
            substate += 1;
        }
    }
}
else if (substate == 10)
{
    if (!instance_exists(oTextBox))
    {
        oGame.fadeOut = true;
        substate += 1;
    }
}
else if (substate == 11)
{
    if (oGame.fadeIn)
    {
        set_view(1728, 1264);
        miscCount = 20;
        substate += 1;
    }
}
else if (substate == 12)
{
    if (!oGame.fadeIn)
    {
        if (camera_get_view_x(view_get_camera(0)) < 1824)
        {
            if (miscCount > 0)
            {
                miscCount -= 1;
            }
            else
            {
                set_xview(camera_get_view_x(view_get_camera(0)) + 1);
                miscCount = 0;
            }
        }
        else
        {
            scrDrawTextBoxOpenedSplit(scrString("ending_06"));
            substate += 1;
        }
    }
}
else if (substate == 13)
{
    if (!instance_exists(oTextBox))
    {
        oGame.fadeOut = true;
        substate += 1;
    }
}
else if (substate == 14)
{
    if (oGame.fadeIn)
    {
        set_view(1856, 960);
        miscCount = 20;
        substate += 1;
    }
}
else if (substate == 15)
{
    if (!oGame.fadeIn)
    {
        if (camera_get_view_x(view_get_camera(0)) > 1728)
        {
            if (miscCount > 0)
            {
                miscCount -= 1;
            }
            else
            {
                set_xview(camera_get_view_x(view_get_camera(0)) - 1);
                miscCount = 0;
            }
        }
        else
        {
            if (storyAnne > 0)
                scrDrawTextBoxOpenedSplit(scrString("ending_07a"));
            else
                scrDrawTextBoxOpenedSplit(scrString("ending_07b"));
            
            substate += 1;
        }
    }
}
else if (substate == 16)
{
    if (!instance_exists(oTextBox))
    {
        oGame.fadeOut = true;
        substate += 1;
    }
}
else if (substate == 17)
{
    if (oGame.fadeIn)
    {
        set_view(0, 688);
        miscCount = 20;
        substate += 1;
    }
}
else if (substate == 18)
{
    if (!oGame.fadeIn)
    {
        if (camera_get_view_x(view_get_camera(0)) < 128)
        {
            if (miscCount > 0)
            {
                miscCount -= 1;
            }
            else
            {
                set_xview(camera_get_view_x(view_get_camera(0)) + 1);
                miscCount = 0;
            }
        }
        else
        {
            scrDrawTextBoxOpenedSplit(scrString("ending_08"));
            substate += 1;
        }
    }
}
else if (substate == 19)
{
    if (!instance_exists(oTextBox))
    {
        oGame.fadeOut = true;
        substate += 1;
    }
}
else if (substate == 20)
{
    if (oGame.fadeIn)
    {
        set_view(96, 304);
        miscCount = 20;
        substate += 1;
    }
}
else if (substate == 21)
{
    if (!oGame.fadeIn)
    {
        if (camera_get_view_y(view_get_camera(0)) < 408)
        {
            if (miscCount > 0)
            {
                miscCount -= 1;
            }
            else
            {
                set_yview(camera_get_view_y(view_get_camera(0)) + 1);
                miscCount = 0;
            }
        }
        else
        {
            scrDrawTextBoxOpenedSplit(scrString("ending_09"));
            substate += 1;
        }
    }
}
else if (substate == 22)
{
    if (!instance_exists(oTextBox))
    {
        oGame.fadeOut = true;
        substate += 1;
    }
}
else if (substate == 23)
{
    if (oGame.fadeIn)
    {
        set_view(608, 360);
        miscCount = 20;
        substate += 1;
    }
}
else if (substate == 24)
{
    if (!oGame.fadeIn)
    {
        if (camera_get_view_y(view_get_camera(0)) > 48)
        {
            if (miscCount > 0)
            {
                miscCount -= 1;
            }
            else
            {
                set_yview(camera_get_view_y(view_get_camera(0)) - 1);
                miscCount = 0;
            }
        }
        else
        {
            scrDrawTextBoxOpenedSplit(scrString("ending_10"));
            substate += 1;
        }
    }
}
else if (substate == 25)
{
    if (!instance_exists(oTextBox))
    {
        oGame.fadeOut = true;
        substate += 1;
    }
}
else if (substate == 26)
{
    if (oGame.fadeIn)
    {
        set_view(64, 72);
        miscCount = 20;
        substate += 1;
    }
}
else if (substate == 27)
{
    if (!oGame.fadeIn)
    {
        if (camera_get_view_y(view_get_camera(0)) > 0)
        {
            if (miscCount > 0)
            {
                miscCount -= 1;
            }
            else
            {
                set_yview(camera_get_view_y(view_get_camera(0)) - 1);
                miscCount = 0;
            }
        }
        else
        {
            scrDrawTextBoxOpenedSplit(scrString("ending_11"));
            miscCount = 240;
            substate = 270;
        }
    }
}
else if (substate == 270)
{
    if (!instance_exists(oTextBox))
    {
        if (miscCount > 0)
            miscCount -= 1;
        else
            substate = 28;
    }
}
else if (substate == 28)
{
    if (!instance_exists(oTextBox))
    {
        with (oGame)
            fadeOut = true;
        
        substate += 1;
    }
}
else if (substate == 29)
{
    if (oGame.fadeIn)
    {
        set_view(528, 1072);
        miscCount = 240;
        substate += 1;
    }
}
else if (substate == 30)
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
            scrollLines = 55;
            scrollMax = scrollLines;
            textAdvance = 5;
            textLingerTime = 180;
            n = 0;
            
            for (i = 0; i < scrollLines; i++)
            {
                strScroll[n] = scrStringManual("game_credits_12_" + string(n + 1), 0);
                strScroll[n] = string_even(strScroll[n], 3);
                n++;
            }
        }
        
        substate += 1;
    }
}
else if (substate == 31)
{
    if (!instance_exists(oDCut))
    {
        instance_create(camera_get_view_x(view_get_camera(0)) + 184, camera_get_view_y(view_get_camera(0)) + 64, o12_cutEndFin);
        substate += 1;
    }
}
