function scr44_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_44");
    global.mGameID[arg0] = 44;
    global.mGameRoom[arg0] = rm44_DinoDefense;
    global.mGameYear[arg0] = 1987.3;
    global.mGameGenre[arg0] = 128;
    global.mGameRealtime[arg0] = false;
    global.mGameMenuStyle[arg0] = 1;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 1;
    global.mGameMultiplayer[arg0] = false;
    global.mGameAttractModeTimer[arg0] = 800;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr44_SaveGame;
    global.mGameInitScript[arg0] = scr44_Init;
    global.mGameCleanupScript[arg0] = -1;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
