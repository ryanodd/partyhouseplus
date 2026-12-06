if (stateCounter++ >= 30)
{
    if (instance_exists(oHighscore))
    {
        scrSwitchState(STATE_HIGHSCORE);
    }
    else if (menuStyle == -1)
    {
        if (!dataIsLoaded())
            exit;
        
        scrSwitchState(STATE_START_GAME);
    }
    else if (logoStyle != 0 && playUFOSoft && !global.SKIP_GAME_INTRO && !inRecordOrPlayback())
    {
        scrSwitchState(STATE_INTRO);
    }
    else
    {
        if (!dataIsLoaded())
            exit;
        
        scrSwitchState(STATE_TITLE);
    }
}
