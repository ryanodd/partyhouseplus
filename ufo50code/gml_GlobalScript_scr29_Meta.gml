function scr29_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_29");
    global.mGameID[arg0] = 29;
    global.mGameRoom[arg0] = rm29_Sacrifice;
    global.mGameYear[arg0] = 1984.2;
    global.mGameGenre[arg0] = 12;
    global.mGameRealtime[arg0] = true;
    global.mGameMenuStyle[arg0] = 15;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 0;
    global.mGameMultiplayer[arg0] = true;
    global.mGameAttractModeTimer[arg0] = 800;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr29_SaveGame;
    global.mGameInitScript[arg0] = -1;
    global.mGameCleanupScript[arg0] = scr29_Cleanup;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
