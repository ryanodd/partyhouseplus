function scr27_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_27");
    global.mGameID[arg0] = 27;
    global.mGameRoom[arg0] = rm27_Parade;
    global.mGameYear[arg0] = 1984.1;
    global.mGameGenre[arg0] = 2;
    global.mGameRealtime[arg0] = true;
    global.mGameMenuStyle[arg0] = 3;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 0;
    global.mGameMultiplayer[arg0] = false;
    global.mGameAttractModeTimer[arg0] = 240;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr27_SaveGame;
    global.mGameInitScript[arg0] = -1;
    global.mGameCleanupScript[arg0] = -1;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
