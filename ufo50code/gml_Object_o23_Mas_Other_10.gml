if (keyboard_check_pressed(ord("0")))
{
    with (o23_Ball)
    {
        shotCount = 0;
        x = logX[0];
        y = logY[0];
        x = 305;
        y = 812;
        xx = x;
        yy = y;
        event_user(EVENT_SHOT_SETUP);
        state = STATE_SHOT_AIM;
        aim = 0;
        shotCharge = 1;
    }
}

if (keyboard_check_pressed(ord("1")))
{
    with (o23_Ball)
    {
        if (myTurn && shotCount > 0)
        {
            shotCount--;
            x = logX[shotCount];
            y = logY[shotCount];
            xx = x;
            yy = y;
            event_user(EVENT_SHOT_SETUP);
            state = STATE_SHOT_AIM;
        }
    }
}

if (keyboard_check_pressed(ord("2")))
    scr23_SetDM(DM_META_MESSAGE, false, false, "TESTING TESTING AHOY");

if (keyboard_check_pressed(ord("3")))
{
    with (o23_Ball)
        myTurn = false;
    
    winnerPlayer = 0;
    endingType = 0;
    scr23_SetDM(DM_OFF);
    scr23_SetState(STATE_WIN);
}

if (keyboard_check_pressed(ord("4")))
{
    with (o23_Ball)
        myTurn = false;
    
    winnerPlayer = 0;
    endingType = 1;
    scr23_SetDM(DM_OFF);
    scr23_SetState(STATE_WIN);
}

if (keyboard_check_pressed(ord("5")))
{
    if (state == STATE_CHARACTER_SELECT)
    {
        navi[0] = 0;
        
        if (navi[1] != -1)
            navi[1] = 1;
        
        specialGolfers = true;
    }
}

if (keyboard_check_pressed(ord("8")))
{
    if (global.g23_currStage > 0)
    {
        muteBGM();
        global.g23_currStage--;
        var _currHole = stageSequence[global.g23_currStage];
        
        if (ds_exists(dsScore, ds_type_grid))
        {
            ds_grid_destroy(dsScore);
            dsScore = -1;
        }
        
        room_goto(holeRoom[_currHole]);
    }
}

if (keyboard_check_pressed(ord("9")))
{
    if (global.g23_currStage < 17)
    {
        muteBGM();
        global.g23_currStage++;
        var _currHole = stageSequence[global.g23_currStage];
        
        if (ds_exists(dsScore, ds_type_grid))
        {
            ds_grid_destroy(dsScore);
            dsScore = -1;
        }
        
        room_goto(holeRoom[_currHole]);
    }
}
