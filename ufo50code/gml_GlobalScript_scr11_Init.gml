function scr11_Init()
{
    global.g11_level = 0;
    global.g11_transition = 0;
    global.g11_input[0] = 0;
    global.g11_input[1] = 0;
    global.g11_bgmTrig = false;
    global.g11_launch = true;
    
    if (room == rmTitleScreens)
    {
        global.g11_input[0] = menuToggle[2];
        global.g11_input[1] = menuToggle[3];
    }
    
    global.g11_metaTrigger = false;
}
