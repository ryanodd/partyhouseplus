function scr51_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_51");
    global.mGameID[arg0] = 51;
    global.mGameRoom[arg0] = rm51_UfoTower;
    global.mGameYear[arg0] = 1989.9999;
    global.mGameGenre[arg0] = 1;
    global.mGameRealtime[arg0] = false;
    global.mGameMenuStyle[arg0] = -1;
    global.mGameIntroStyle[arg0] = 4;
    global.mGameLogoStyle[arg0] = 0;
    global.mGameMultiplayer[arg0] = false;
    global.mGameAttractModeTimer[arg0] = 0;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr51_SaveGame;
    global.mGameInitScript[arg0] = -1;
    global.mGameCleanupScript[arg0] = -1;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
