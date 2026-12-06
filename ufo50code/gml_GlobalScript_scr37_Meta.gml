function scr37_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_37");
    global.mGameID[arg0] = 37;
    global.mGameRoom[arg0] = rm37_Incremental;
    global.mGameYear[arg0] = 1988.9;
    global.mGameGenre[arg0] = 1;
    global.mGameRealtime[arg0] = true;
    global.mGameMenuStyle[arg0] = 1;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 2;
    global.mGameMultiplayer[arg0] = false;
    global.mGameAttractModeTimer[arg0] = 1600;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 40;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr37_SaveGame;
    global.mGameInitScript[arg0] = -1;
    global.mGameCleanupScript[arg0] = scr37_Cleanup;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
