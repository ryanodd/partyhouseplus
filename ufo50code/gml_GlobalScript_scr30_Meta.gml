function scr30_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_30");
    global.mGameID[arg0] = 30;
    global.mGameRoom[arg0] = rm30_Overbold;
    global.mGameYear[arg0] = 1987.7;
    global.mGameGenre[arg0] = 34;
    global.mGameRealtime[arg0] = true;
    global.mGameMenuStyle[arg0] = 16;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 1;
    global.mGameMultiplayer[arg0] = true;
    global.mGameAttractModeTimer[arg0] = 800;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr30_SaveGame;
    global.mGameInitScript[arg0] = -1;
    global.mGameCleanupScript[arg0] = scr30_Cleanup;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
