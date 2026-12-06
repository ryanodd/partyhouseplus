function scr50_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_50");
    global.mGameID[arg0] = 50;
    global.mGameRoom[arg0] = rm50_DinoGods;
    global.mGameYear[arg0] = 1985.1;
    global.mGameGenre[arg0] = 128;
    global.mGameRealtime[arg0] = false;
    global.mGameMenuStyle[arg0] = 13;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 0;
    global.mGameMultiplayer[arg0] = true;
    global.mGameAttractModeTimer[arg0] = 800;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr50_SaveGame;
    global.mGameInitScript[arg0] = -1;
    global.mGameCleanupScript[arg0] = scr50_Cleanup;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
