function scr33_Debug()
{
    if (keyboard_check_pressed(ord("0")))
    {
        if (numPlayers != 2)
            numPlayers = !numPlayers;
    }
    
    if (keyboard_check_pressed(ord("1")))
    {
        debugOn = !debugOn;
        
        with (o33___Wall)
            visible = !visible;
        
        with (o33_Sand)
            visible = !visible;
        
        with (o33_Water)
            visible = !visible;
    }
    
    if (keyboard_check_pressed(ord("2")))
        upgrades[player][UP_AIMING] = !upgrades[player][UP_AIMING];
    
    if (keyboard_check_pressed(ord("3")))
    {
        with (o33__Unit)
        {
            if (player == 2)
                hp = 0;
        }
    }
    
    if (keyboard_check_pressed(ord("4")))
    {
        campaignWinner = 1;
        room_goto(rm33_DiscLords);
        futureState = STATE_WAR_OVER;
    }
    
    if (keyboard_check_pressed(ord("5")))
        fogMargin += FOG_MARGIN_DELTA;
    
    if (keyboard_check_pressed(ord("6")))
    {
        futureState = STATE_WAR_SETUP;
        state = STATE_MODE_SELECT;
        lvlMapLayout = scrChoose(0, 1, 2, 3);
    }
    
    if (keyboard_check_pressed(ord("7")))
    {
        with (o33__Unit)
        {
            if (player == 1)
                hp = 0;
        }
    }
    
    if (keyboard_check_pressed(ord("8")))
    {
        metaMode = META_STORY;
        campaignWinner = 1;
        lvl = 10;
        futureState = STATE_WAR_OVER;
    }
    
    if (keyboard_check_pressed(ord("9")))
    {
        campaignWinner = 2;
        room_goto(rm33_DiscLords);
        futureState = STATE_WAR_OVER;
    }
}
