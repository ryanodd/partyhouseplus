function scr31_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_31");
    global.mGameID[arg0] = 31;
    global.mGameRoom[arg0] = rm31_Elfazar_lv1;
    global.mGameYear[arg0] = 1988.8;
    global.mGameGenre[arg0] = 34;
    global.mGameRealtime[arg0] = true;
    global.mGameMenuStyle[arg0] = 2;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 2;
    global.mGameMultiplayer[arg0] = true;
    global.mGameAttractModeTimer[arg0] = 800;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr31_SaveGame;
    global.mGameInitScript[arg0] = scr31_Init;
    global.mGameCleanupScript[arg0] = scr31_Cleanup;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
