function scr16_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_16");
    global.mGameID[arg0] = 16;
    global.mGameRoom[arg0] = rm16_Warptank;
    global.mGameYear[arg0] = 1985.9;
    global.mGameGenre[arg0] = 9;
    global.mGameRealtime[arg0] = true;
    global.mGameMenuStyle[arg0] = 1;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 0;
    global.mGameMultiplayer[arg0] = false;
    global.mGameAttractModeTimer[arg0] = 1200;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr16_SaveGame;
    global.mGameInitScript[arg0] = scr16_Init;
    global.mGameCleanupScript[arg0] = -1;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
