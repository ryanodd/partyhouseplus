if (!init)
{
    if (place_meeting(x, y - 1, oPlayer))
    {
        yy[0] += 16;
        yy[1] -= 16;
        state = STATE_OPEN_1;
    }
    else if (dest == -1)
    {
        state = STATE_INACTIVE;
    }
    
    if (room == rm16_Warptank)
    {
        inHub = true;
        clearStatus = global.g16_lvClear[dest];
        
        if (global.g16_cs == -1)
            visible = true;
    }
    
    if (dest == 11 || dest == 17 || dest == 26)
        arena = true;
    
    init = true;
}

if (tBlink++ >= 12)
{
    tBlink = 0;
}
else if (state == STATE_CLOSE_1)
{
    t = ++t % 2;
    
    if (t == 0)
    {
        var ym = 1;
        
        if (step == 0)
            ym = 10;
        else if (step == 1)
            ym = 4;
        
        yy[0] += ym;
        yy[1] -= ym;
        
        if (step++ == 3)
        {
            with (o16_Mas)
                scrSfx(soundCapsuleCloseB, 80);
            
            flash = true;
            state = STATE_CLOSE_2;
        }
    }
}
else if (state == STATE_CLOSE_2)
{
    t++;
    
    if (t >= 105)
    {
        if (instance_exists(o16_Mas))
        {
            if (global.cheatID == 1)
            {
                scr16_Init();
                room_goto(rm16_Warptank);
                exit;
            }
            else if (dest == 100)
            {
                global.g16_xCP = -1;
                global.g16_yCP = -1;
                
                if (global.g16_lvClear[global.g16_lvCurr] == UnknownEnum.Value_0)
                {
                    global.g16_lvClear[global.g16_lvCurr] = UnknownEnum.Value_1;
                    var clearCount = 0;
                    
                    for (var i = 0; i < 31; i++)
                    {
                        if (global.g16_lvClear[i] == UnknownEnum.Value_0)
                            continue;
                        
                        clearCount++;
                    }
                    
                    if (clearCount == 1)
                        global.g16_cs = 0;
                    else if (clearCount == 4)
                        global.g16_cs = 1;
                    else if (clearCount == 9)
                        global.g16_cs = 2;
                    else if (clearCount == 14)
                        global.g16_cs = 4;
                    else if (clearCount == 22)
                        global.g16_cs = 6;
                }
                
                if (global.g16_lvTime[global.g16_lvCurr] == -1 || global.g16_lvCurrTime < global.g16_lvTime[global.g16_lvCurr])
                    global.g16_lvTime[global.g16_lvCurr] = global.g16_lvCurrTime;
                
                if (coffeeCollect)
                    global.g16_lvClear[global.g16_lvCurr] = UnknownEnum.Value_2;
                
                scrSaveGame(0);
            }
            else if (dest == 999)
            {
                global.g16_lvClear[30] = UnknownEnum.Value_1;
                
                if (global.g16_lvTime[30] == -1 || global.g16_lvCurrTime < global.g16_lvTime[30])
                    global.g16_lvTime[30] = global.g16_lvCurrTime;
                
                with (o16_Mas)
                {
                    t = 0;
                    state = 201;
                }
                
                state = STATE_INACTIVE;
                exit;
            }
            else
            {
                global.g16_xHub = x;
                global.g16_yHub = y - 16;
                global.g16_xCam = camera_get_view_x(view_get_camera(0));
                global.g16_xCamMin = o16_Mas.xCamMin;
                global.g16_xCamMax = o16_Mas.xCamMax;
                global.g16_yCam = camera_get_view_y(view_get_camera(0));
                global.g16_yCamMin = o16_Mas.yCamMin;
                global.g16_yCamMax = o16_Mas.yCamMax;
                global.g16_camera_mode_stored = global.g16_camera_mode;
            }
            
            global.g16_lvCurr = dest;
            global.g16_lvCurrTime = 0;
            room_goto(o16_Mas.lvRoom[global.g16_lvCurr]);
            exit;
        }
    }
    
    if (t == 3)
    {
        flash = false;
    }
    else if (t == 45)
    {
        if (dest != 999)
        {
            with (o16_Mas)
            {
                displaySectorInfo = false;
                blackScreen = true;
            }
        }
    }
}
else if (state == STATE_OPEN_1)
{
    if (t++ == 45)
    {
        with (o16_Mas)
            scrSfx(soundCapsuleOpen, 80);
        
        t = 0;
        state = STATE_OPEN_2;
    }
}
else if (state == STATE_OPEN_2)
{
    if (t++ >= 2)
    {
        t = 0;
        var ym = 1;
        
        if (step == 0)
            ym = 10;
        else if (step == 1)
            ym = 4;
        
        yy[0] -= ym;
        yy[1] += ym;
        
        if (step++ == 3)
        {
            t = 0;
            step = 0;
            
            if (inHub)
                state = STATE_TEMP_INACTIVE;
            else
                state = STATE_INACTIVE;
        }
    }
}
else if (state == STATE_TEMP_INACTIVE)
{
    if (!place_meeting(x, y - 1, oPlayer))
        state = STATE_IDLE;
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2
}
