function scr16_Init()
{
    global.g16_lvCurr = 100;
    global.g16_lvCurrTime = 0;
    global.g16_lvClear = array_create(31, UnknownEnum.Value_0);
    global.g16_lvTime = array_create(31, -1);
    global.g16_bossClear = UnknownEnum.Value_0;
    global.g16_camera_mode = UnknownEnum.Value_0;
    global.g16_camera_mode_stored = UnknownEnum.Value_0;
    global.g16_xCam = 768;
    global.g16_xCamMin = 768;
    global.g16_xCamMax = 768;
    global.g16_yCam = 1120;
    global.g16_yCamMin = 1120;
    global.g16_yCamMax = 1120;
    global.g16_tankCurr = 0;
    global.g16_tankPrev = 0;
    global.g16_xCP = -1;
    global.g16_yCP = -1;
    global.g16_xHub = 944;
    global.g16_yHub = 1280;
    global.g16_cs = -1;
    global.g16_gameStart = true;
    global.g16_levelSelectState = 0;
}

enum UnknownEnum
{
    Value_0
}
