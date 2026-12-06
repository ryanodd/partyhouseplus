function scr26_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_26");
    global.mGameID[arg0] = 26;
    global.mGameRoom[arg0] = rm26_Soccer;
    global.mGameYear[arg0] = 1984.7;
    global.mGameGenre[arg0] = 6;
    global.mGameRealtime[arg0] = true;
    global.mGameMenuStyle[arg0] = 4;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 0;
    global.mGameMultiplayer[arg0] = true;
    global.mGameAttractModeTimer[arg0] = 800;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr26_SaveGame;
    global.mGameInitScript[arg0] = -1;
    global.mGameCleanupScript[arg0] = -1;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
