function scr23_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_23");
    global.mGameID[arg0] = 23;
    global.mGameRoom[arg0] = rm23_Pingolf00;
    global.mGameYear[arg0] = 1987.4;
    global.mGameGenre[arg0] = 64;
    global.mGameRealtime[arg0] = false;
    global.mGameMenuStyle[arg0] = 2;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 1;
    global.mGameMultiplayer[arg0] = true;
    global.mGameAttractModeTimer[arg0] = 800;
    global.mGameTitleSlideStyle[arg0] = 1;
    global.mGameTitleSlideTime[arg0] = 30;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr23_SaveGame;
    global.mGameInitScript[arg0] = scr23_Init;
    global.mGameCleanupScript[arg0] = scr23_Cleanup;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
