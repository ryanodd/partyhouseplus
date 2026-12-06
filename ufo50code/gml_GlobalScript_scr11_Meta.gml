function scr11_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_11");
    global.mGameID[arg0] = 11;
    global.mGameRoom[arg0] = rm11_MooncatA;
    global.mGameYear[arg0] = 1985.2;
    global.mGameGenre[arg0] = 4;
    global.mGameRealtime[arg0] = true;
    global.mGameMenuStyle[arg0] = 11;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 0;
    global.mGameMultiplayer[arg0] = true;
    global.mGameAttractModeTimer[arg0] = 1200;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr11_SaveGame;
    global.mGameInitScript[arg0] = scr11_Init;
    global.mGameCleanupScript[arg0] = -1;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
