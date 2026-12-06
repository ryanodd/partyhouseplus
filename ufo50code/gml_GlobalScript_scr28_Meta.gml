function scr28_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_28");
    global.mGameID[arg0] = 28;
    global.mGameRoom[arg0] = rm28_Ufoparty;
    global.mGameYear[arg0] = 1985.8;
    global.mGameGenre[arg0] = 64;
    global.mGameRealtime[arg0] = true;
    global.mGameMenuStyle[arg0] = 2;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 0;
    global.mGameMultiplayer[arg0] = true;
    global.mGameAttractModeTimer[arg0] = 800;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr28_SaveGame;
    global.mGameInitScript[arg0] = -1;
    global.mGameCleanupScript[arg0] = scr28_Cleanup;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
