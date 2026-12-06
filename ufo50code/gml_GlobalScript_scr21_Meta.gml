function scr21_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_21");
    global.mGameID[arg0] = 21;
    global.mGameRoom[arg0] = rm21_Waldorf;
    global.mGameYear[arg0] = 1986.1;
    global.mGameGenre[arg0] = 6;
    global.mGameRealtime[arg0] = false;
    global.mGameMenuStyle[arg0] = 7;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 0;
    global.mGameMultiplayer[arg0] = true;
    global.mGameAttractModeTimer[arg0] = 800;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr21_SaveGame;
    global.mGameInitScript[arg0] = -1;
    global.mGameCleanupScript[arg0] = scr21_Cleanup;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
