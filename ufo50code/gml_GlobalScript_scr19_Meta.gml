function scr19_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_19");
    global.mGameID[arg0] = 19;
    global.mGameRoom[arg0] = rm19_divers01;
    global.mGameYear[arg0] = 1986.97;
    global.mGameGenre[arg0] = 16;
    global.mGameRealtime[arg0] = false;
    global.mGameMenuStyle[arg0] = 1;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 0;
    global.mGameMultiplayer[arg0] = false;
    global.mGameAttractModeTimer[arg0] = 1200;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr19_SaveGame;
    global.mGameInitScript[arg0] = scr19_Init;
    global.mGameCleanupScript[arg0] = scr19_Cleanup;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
