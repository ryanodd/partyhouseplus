SUB_INIT = 0;
SUB_LOGO = 1;

if (substate == SUB_INIT)
{
    if (logoStyle == 0)
    {
        scrSwitchState(STATE_TITLE);
        exit;
    }
    
    if (logoStyle == 2)
        scrBGM(bgm00_stingUFOSoft, false);
    
    logo = instance_create_depth(192, 108, 0, oUFOSoft);
    
    if (instance_exists(logo))
        logo.style = logoStyle;
    
    scrSwitchSub(SUB_LOGO);
}
else if (substate == SUB_LOGO)
{
    if (!instance_exists(oUFOSoft))
    {
        if (!dataIsLoaded())
            exit;
        
        scrSwitchState(STATE_TITLE);
    }
}
