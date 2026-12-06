function scr08_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_8");
    global.mGameID[arg0] = 8;
    global.mGameRoom[arg0] = rm08_UFO_VR;
    global.mGameYear[arg0] = 1989.5;
    global.mGameGenre[arg0] = 34;
    global.mGameRealtime[arg0] = true;
    global.mGameMenuStyle[arg0] = 0;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 2;
    global.mGameMultiplayer[arg0] = false;
    global.mGameAttractModeTimer[arg0] = 800;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr08_SaveGame;
    global.mGameInitScript[arg0] = scr08_Init;
    global.mGameCleanupScript[arg0] = scr08_Cleanup;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
