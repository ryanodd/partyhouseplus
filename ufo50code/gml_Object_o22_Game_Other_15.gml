if (substate == 0)
{
    if (miscCount++ >= 30)
    {
        with (o22_Ref)
            scr22_SwitchState(STATE_INACTIVE);
        
        set_view(768, 224);
        sel = 0;
        metaCount = 0;
        scr22_SwitchSub(1);
    }
}
else if (substate == 1)
{
    if (pressUp || pressDown)
    {
        scrSfx(sfx_navi01, 50);
        sel = !sel;
    }
    
    if (fire1)
        metaCount++;
    else
        metaCount = 0;
    
    if (fire2pressed)
    {
        if (sel == 0)
            scrSfx(sfx_select02, 51);
        else
            scrSfx(sfx_die04, 51);
        
        scr22_SwitchSub(2);
    }
}
else if (substate == 2)
{
    if (miscCount++ >= 60)
        scr22_SwitchSub(3);
}
else if (substate == 3)
{
    if (miscCount++ >= 30)
    {
        if (sel == 0)
        {
            continued = true;
            continuesUsed++;
            scr22_SwitchState(STATE_MATCH_PREP);
        }
        else
        {
            scrExitToTitleScreen();
        }
    }
}
