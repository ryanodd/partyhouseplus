function scr49_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_49");
    global.mGameID[arg0] = 49;
    global.mGameRoom[arg0] = rm49_PaintRacer;
    global.mGameYear[arg0] = 1983.8;
    global.mGameGenre[arg0] = 2;
    global.mGameRealtime[arg0] = true;
    global.mGameMenuStyle[arg0] = 4;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 0;
    global.mGameMultiplayer[arg0] = true;
    global.mGameAttractModeTimer[arg0] = 800;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr49_SaveGame;
    global.mGameInitScript[arg0] = -1;
    global.mGameCleanupScript[arg0] = scr49_Cleanup;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
