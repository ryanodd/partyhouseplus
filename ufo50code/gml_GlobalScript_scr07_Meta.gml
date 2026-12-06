function scr07_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_7");
    global.mGameID[arg0] = 7;
    global.mGameRoom[arg0] = rm07_GravGuns;
    global.mGameYear[arg0] = 1987.2;
    global.mGameGenre[arg0] = 5;
    global.mGameRealtime[arg0] = true;
    global.mGameMenuStyle[arg0] = 1;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 0;
    global.mGameMultiplayer[arg0] = false;
    global.mGameAttractModeTimer[arg0] = 1200;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr07_SaveGame;
    global.mGameInitScript[arg0] = scr07_Init;
    global.mGameCleanupScript[arg0] = scr07_Cleanup;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
