function scr06_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_6");
    global.mGameID[arg0] = 6;
    global.mGameRoom[arg0] = rm06_Golfania;
    global.mGameYear[arg0] = 1985.7;
    global.mGameGenre[arg0] = 1;
    global.mGameRealtime[arg0] = false;
    global.mGameMenuStyle[arg0] = 1;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 0;
    global.mGameMultiplayer[arg0] = false;
    global.mGameAttractModeTimer[arg0] = 800;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr06_SaveGame;
    global.mGameInitScript[arg0] = scr06_Init;
    global.mGameCleanupScript[arg0] = scr06_Cleanup;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
