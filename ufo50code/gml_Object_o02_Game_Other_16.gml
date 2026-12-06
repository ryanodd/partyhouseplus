SUB_VICTORY = 0;
SUB_CREDITS_START = 1;
SUB_CREDITS = 2;
SUB_END = 3;

if (substate == SUB_VICTORY)
{
    if (stateCounter == 0)
        scrSfx(soundWinCampaign, 120);
    
    if (stateCounter++ >= 320)
        scrSwitchSub(SUB_CREDITS_START);
}
else if (substate == SUB_CREDITS_START)
{
    var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
    
    with (obj)
    {
        style = 2;
        scrollX = 192;
        scrollLines = 30;
        scrollCentered = true;
        
        for (var n = 0; n < scrollLines; n++)
        {
            strScroll[n] = scrStringManual("game_credits_2_" + string(n + 1), 0);
            strScroll[n] = string_even(strScroll[n], 3);
        }
    }
    
    scrBGM(bgm02_gameplay);
    scrSwitchSub(SUB_CREDITS);
}
else if (substate == SUB_CREDITS)
{
    if (!ver(oDCut))
        scrSwitchSub(SUB_END);
}
else if (substate == SUB_END)
{
    if (fire2pressed)
        scrExitToTitleScreen();
}
