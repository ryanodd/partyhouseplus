function scr38_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_38");
    global.mGameID[arg0] = 38;
    global.mGameRoom[arg0] = rm38_UFO_II;
    global.mGameYear[arg0] = 1987.85;
    global.mGameGenre[arg0] = 1;
    global.mGameRealtime[arg0] = true;
    global.mGameMenuStyle[arg0] = 0;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 2;
    global.mGameMultiplayer[arg0] = false;
    global.mGameAttractModeTimer[arg0] = 800;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr38_SaveGame;
    global.mGameInitScript[arg0] = scr38_Init;
    global.mGameCleanupScript[arg0] = scr38_Cleanup;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
