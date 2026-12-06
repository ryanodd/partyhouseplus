function scr45_MissionFail()
{
    with (o45__Game)
    {
        muteBGM();
        bgmTrig = false;
        state = GAMESTATE_GAME_OVER;
        buttonDelay = 120;
        miscCount = 260;
    }
}
