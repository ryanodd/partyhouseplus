if (state == STATE_CHAR_SELECT || state == STATE_DRAFT)
    scrGetInputBoth();
else
    scrGetInput(0);

if (global.attractMode && (fire2pressed || fire1pressed))
    scrExitToTitleScreen();

timer++;

if ((timer % 8) == 0)
    flicker8 = !flicker8;

if ((timer % 4) == 0)
    flicker4 = !flicker4;

if ((timer % 8) == 0)
    colorIndex++;

if (colorIndex >= array_length(colorList))
    colorIndex = 0;

if (screenShake && !freezeFrame)
{
    screenShake--;
    set_view(scrIRandomRange(-2, 2), scrIRandomRange(-2, 2));
}
else
{
    set_view(0, 0);
}

if (freezeFrame)
{
    freezeFrame--;
    
    if (freezeFrame == 0)
    {
        with (o42__Player)
            disableAll = false;
        
        with (o42__FX)
            disableAll = false;
        
        with (o42__Weapon)
            disableAll = false;
        
        with (o42_ExplosionBig)
            disableAll = false;
        
        with (o42_WallTorch)
            disableAll = false;
        
        with (o42_Ring)
            disableAll = false;
        
        with (o42_PlatformMoving)
            disableAll = false;
        
        with (o42_LandMine)
            disableAll = false;
    }
}

if (slowMotion && !freezeFrame)
{
    if ((timer % 2) == 0)
        scr42_FreezeFrame(1);
}

if (futureState != state)
{
    prevState = state;
    state = futureState;
    subState = 0;
    stateTimer = 0;
}

event_user(state);

if (char[0] == CHAR_SEPHY && char[1] == CHAR_RECK)
    global.solutionState = true;
else if (char[0] == CHAR_RECK && char[1] == CHAR_SEPHY)
    global.solutionState = true;
else
    global.solutionState = false;
