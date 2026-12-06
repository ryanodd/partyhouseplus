function scr10_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_10");
    global.mGameID[arg0] = 10;
    global.mGameRoom[arg0] = rm10_SubHunt;
    global.mGameYear[arg0] = 1986.2;
    global.mGameGenre[arg0] = 33;
    global.mGameRealtime[arg0] = true;
    global.mGameMenuStyle[arg0] = 1;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 0;
    global.mGameMultiplayer[arg0] = false;
    global.mGameAttractModeTimer[arg0] = 1600;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr10_SaveGame;
    global.mGameInitScript[arg0] = scr10_Init;
    global.mGameCleanupScript[arg0] = scr10_Cleanup;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
