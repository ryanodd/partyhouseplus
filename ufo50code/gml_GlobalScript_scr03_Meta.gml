function scr03_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_3");
    global.mGameID[arg0] = 3;
    global.mGameRoom[arg0] = rm03_UFO_w1;
    global.mGameYear[arg0] = 1985.6;
    global.mGameGenre[arg0] = 2;
    global.mGameRealtime[arg0] = true;
    global.mGameMenuStyle[arg0] = 3;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 0;
    global.mGameMultiplayer[arg0] = false;
    global.mGameAttractModeTimer[arg0] = 800;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr03_SaveGame;
    global.mGameInitScript[arg0] = scr03_Init;
    global.mGameCleanupScript[arg0] = scr03_Cleanup;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
