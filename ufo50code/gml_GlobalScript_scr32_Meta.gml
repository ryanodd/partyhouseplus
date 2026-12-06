function scr32_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_32");
    global.mGameID[arg0] = 32;
    global.mGameRoom[arg0] = rm32_Onion;
    global.mGameYear[arg0] = 1986.3;
    global.mGameGenre[arg0] = 2;
    global.mGameRealtime[arg0] = true;
    global.mGameMenuStyle[arg0] = 0;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 0;
    global.mGameMultiplayer[arg0] = false;
    global.mGameAttractModeTimer[arg0] = 800;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr32_SaveGame;
    global.mGameInitScript[arg0] = scr32_Init;
    global.mGameCleanupScript[arg0] = scr32_Cleanup;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
