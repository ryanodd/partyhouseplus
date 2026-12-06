if (state == GAMESTATE_HOTEL_SLEEP)
{
    if (!oGame.fadeOut && oGame.sprite_index == sFadeBlack)
    {
        camoCount = 0;
        
        if (area == AREA_ELPASAJE_HOTEL)
        {
            scr12_WarpSetDest(false, -1, area, AREA_ELPASAJE_HOTELGHOST, 2112, 0, 384, 216, 2384, 112, false, false);
        }
        else if (area == AREA_ISLANDHOUSE_INSIDE)
        {
            for (i = 0; i < numPlayers; i++)
            {
                obj = party[i];
                obj.x = 2768;
                obj.y = 528;
            }
        }
        else
        {
            with (o12_Player)
            {
                x += 160;
                y -= 32;
            }
        }
        
        state += 1;
    }
    
    with (o12_Player)
        canCheck = true;
    
    exit;
}
else if (state == GAMESTATE_HOTEL_WAKEUP)
{
    if (!oGame.fadeIn && oGame.sprite_index == -1)
    {
        bgmTrig = false;
        bgmTrigSuppress = true;
        state = 0;
        newDayPear = true;
        scrSaveGame(0);
        
        if (area == AREA_ELPASAJE_HOTELGHOST)
            scrDrawTextBoxSplit(scrString("hotel_wake_up_night"));
        else
            scrDrawTextBoxSplit(scrString("hotel_wake_up"));
    }
    
    with (o12_Player)
        canCheck = true;
    
    exit;
}
else if (state == GAMESTATE_FRANCESCO_SLEEP)
{
    if (!oGame.fadeOut && oGame.sprite_index == sFadeBlack)
    {
        with (o12_Player)
        {
            x = 2944;
            y = 1184;
        }
        
        state += 1;
    }
    
    with (o12_Player)
        canCheck = true;
    
    exit;
}
else if (state == GAMESTATE_FRANCESCO_WAKEUP)
{
    if (!oGame.fadeIn && oGame.sprite_index == -1)
    {
        state = 0;
        scrSaveGame(0);
    }
    
    with (o12_Player)
        canCheck = true;
    
    exit;
}
else if (state == GAMESTATE_GUNSMITH_FINISH)
{
    if (!oGame.fadeIn && oGame.sprite_index == -1)
    {
        state = 0;
        scr12_InvRemove("ABYSSIDIAN");
        scr12_InvAdd("c CALAMITY", 1);
        storyGunsmith = 2;
        scrDrawTextBox(scrString("gunsmith_finished_01"), scrString("gunsmith_finished_02"), scrString("gunsmith_finished_03"));
    }
    
    with (o12_Player)
        canCheck = true;
    
    exit;
}
else if (state == GAMESTATE_BRIDGE_FIXED_1)
{
    if (!oGame.fadeOut && oGame.sprite_index == sFadeBlack)
    {
        prevArea = area;
        area = 108;
        areaX = 928;
        areaY = 832;
        areaWidth = 384;
        areaHeight = 216;
        
        with (o12_Player)
            x += 400;
        
        state += 1;
    }
    
    with (o12_Player)
        canCheck = true;
    
    exit;
}
else if (state == GAMESTATE_BRIDGE_FIXED_2)
{
    if (!oGame.fadeIn && oGame.sprite_index == -1)
        state = 0;
    
    with (o12_Player)
        canCheck = true;
    
    exit;
}

if (state == GAMESTATE_CAMP_SLEEP)
{
    if (!oGame.fadeOut && oGame.sprite_index == sFadeBlack)
        state += 1;
    
    with (o12_Player)
        canCheck = true;
    
    exit;
}
else if (state == GAMESTATE_CAMP_WAKEUP)
{
    if (!oGame.fadeIn && oGame.sprite_index == -1)
    {
        bgmTrig = false;
        bgmTrigSuppress = true;
        scrDrawTextBoxSplit(scrString("bedrolls_wake_up"));
        
        with (oTextBox)
            height = 48;
        
        state = 0;
        
        with (o12_Player)
            canCheck = true;
    }
    
    exit;
}
