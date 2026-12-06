function scr35_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_35");
    global.mGameID[arg0] = 35;
    global.mGameRoom[arg0] = rm35_DunSlash;
    global.mGameYear[arg0] = 1988.03;
    global.mGameGenre[arg0] = 17;
    global.mGameRealtime[arg0] = true;
    global.mGameMenuStyle[arg0] = 1;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 2;
    global.mGameMultiplayer[arg0] = false;
    global.mGameAttractModeTimer[arg0] = 1200;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 40;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr35_SaveGame;
    global.mGameInitScript[arg0] = scr35_Init;
    global.mGameCleanupScript[arg0] = scr35_Cleanup;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
