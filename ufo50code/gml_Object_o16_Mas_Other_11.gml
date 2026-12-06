var _restart = false;

if (keyboard_check_pressed(ord("1")))
{
    for (var i = 0; i < 31; i++)
    {
        if (lvRoom[i] == -1)
            continue;
        
        if (!lvHasCoffee[i])
            global.g16_lvClear[i] = UnknownEnum.Value_1;
        else
            global.g16_lvClear[i] = UnknownEnum.Value_2;
    }
    
    scrSaveGame(0);
    _restart = true;
}

if (keyboard_check_pressed(ord("2")))
{
    for (var i = 0; i < 31; i++)
    {
        if (lvRoom[i] == -1)
            continue;
        
        if (global.g16_lvClear[i] == UnknownEnum.Value_0)
        {
            if (!lvHasCoffee[i])
                global.g16_lvClear[i] = UnknownEnum.Value_1;
            else
                global.g16_lvClear[i] = UnknownEnum.Value_2;
            
            scrSaveGame(0);
            break;
        }
    }
    
    _restart = true;
}

if (keyboard_check_pressed(ord("3")))
{
    if (global.g16_bossClear != UnknownEnum.Value_3)
        global.g16_bossClear++;
    
    scrSaveGame(0);
    _restart = true;
}

if (keyboard_check_pressed(ord("4")))
{
    global.g16_tankCurr++;
    
    if (global.g16_tankCurr > 4)
        global.g16_tankCurr = 0;
    
    scrSaveGame(0);
    _restart = true;
}

if (keyboard_check_pressed(ord("5")))
{
    global.g16_lvCurr = global.testLevel++;
    show_message("going to level " + string(global.g16_lvCurr));
    
    while (global.testLevel == 14 || global.testLevel == 21 || global.testLevel == 22 || global.testLevel == 29)
        global.testLevel++;
    
    global.g16_lvCurrTime = 0;
    global.g16_xHub = x;
    global.g16_yHub = y - 16;
    global.g16_xCam = camera_get_view_x(view_get_camera(0));
    global.g16_xCamMin = o16_Mas.xCamMin;
    global.g16_xCamMax = o16_Mas.xCamMax;
    global.g16_yCam = camera_get_view_y(view_get_camera(0));
    global.g16_yCamMin = o16_Mas.yCamMin;
    global.g16_yCamMax = o16_Mas.yCamMax;
    room_goto(o16_Mas.lvRoom[global.g16_lvCurr]);
}

if (keyboard_check_pressed(ord("6")))
{
    if (!lvHasCoffee[global.g16_lvCurr])
        global.g16_lvClear[global.g16_lvCurr] = UnknownEnum.Value_1;
    else
        global.g16_lvClear[global.g16_lvCurr] = UnknownEnum.Value_2;
    
    scrSaveGame(0);
}

if (keyboard_check_pressed(ord("8")))
{
    with (oPlayer)
    {
        active = false;
        scrInputClear();
    }
    
    endType = 0;
    blackScreen = true;
    t = 0;
    step = 0;
    str[0] = "";
    str[1] = "";
    state = 210;
}

if (keyboard_check_pressed(ord("9")))
{
    with (oPlayer)
    {
        active = false;
        scrInputClear();
    }
    
    endType = 1;
    blackScreen = true;
    t = 0;
    step = 0;
    str[0] = "";
    str[1] = "";
    state = 210;
}

if (_restart)
{
    global.g16_lvCurr = 100;
    global.g16_xCP = -1;
    global.g16_yCP = -1;
    global.g16_xHub = 944;
    global.g16_yHub = 1280;
    global.g16_xCam = 768;
    global.g16_xCamMin = 768;
    global.g16_xCamMax = 768;
    global.g16_yCam = 1120;
    global.g16_yCamMin = 1120;
    global.g16_yCamMax = 1120;
    room_goto(rm16_Warptank);
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3
}
