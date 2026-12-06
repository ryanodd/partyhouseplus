if (substate == 0)
{
    if (!endingMatch)
        scrBGM(bgm22_stingStart, false);
    
    scr22_SwitchSub(1);
}
else if (substate == 1)
{
    if (miscCount++ == 120)
    {
        if (!endingMatch)
            muteBGM();
        
        scr22_SwitchState(STATE_PLAY_BALL);
    }
}
