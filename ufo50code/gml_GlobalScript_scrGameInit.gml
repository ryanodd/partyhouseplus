function scrGameInit()
{
    if (!scrInGame())
        return false;
    
    if (script_exists(global.mGameInitScript[global.currGame]))
        script_execute(global.mGameInitScript[global.currGame]);
    
    scrFontDefault();
    global.inputPlayback = array_create(0);
    global.inputFrame = 0;
    global.newInputFrame = true;
    global.playbackMode = false;
    global.amPressUp = false;
    global.amHoldUp = false;
    global.amPressDown = false;
    global.amHoldDown = false;
    global.amPressLeft = false;
    global.amHoldLeft = false;
    global.amPressRight = false;
    global.amHoldRight = false;
    global.amFire1pressed = false;
    global.amFire1 = false;
    global.amFire1released = false;
    global.amFire2pressed = false;
    global.amFire2 = false;
    global.amFire2released = false;
    return true;
}
