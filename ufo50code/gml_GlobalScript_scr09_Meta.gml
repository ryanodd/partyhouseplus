function scr09_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_9");
    global.mGameID[arg0] = 9;
    global.mGameRoom[arg0] = rm09_FistHell;
    global.mGameYear[arg0] = 1987.6;
    global.mGameGenre[arg0] = 2;
    global.mGameRealtime[arg0] = true;
    global.mGameMenuStyle[arg0] = 2;
    global.mGameIntroStyle[arg0] = 2;
    global.mGameLogoStyle[arg0] = 1;
    global.mGameMultiplayer[arg0] = true;
    global.mGameAttractModeTimer[arg0] = 800;
    global.mGameTitleSlideStyle[arg0] = 1;
    global.mGameTitleSlideTime[arg0] = 30;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr09_SaveGame;
    global.mGameInitScript[arg0] = -1;
    global.mGameCleanupScript[arg0] = scr09_Cleanup;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
