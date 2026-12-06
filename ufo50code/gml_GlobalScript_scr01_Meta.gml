function scr01_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_1");
    global.mGameID[arg0] = 1;
    global.mGameRoom[arg0] = rm01_Sacrifice;
    global.mGameYear[arg0] = 1987.55;
    global.mGameGenre[arg0] = 5;
    global.mGameRealtime[arg0] = true;
    global.mGameMenuStyle[arg0] = 2;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 1;
    global.mGameMultiplayer[arg0] = true;
    global.mGameAttractModeTimer[arg0] = 800;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr01_SaveGame;
    global.mGameInitScript[arg0] = scr01_Init;
    global.mGameCleanupScript[arg0] = -1;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
