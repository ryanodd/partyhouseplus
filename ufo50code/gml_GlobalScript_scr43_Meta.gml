function scr43_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_43");
    global.mGameID[arg0] = 43;
    global.mGameRoom[arg0] = rm43_HotFoot;
    global.mGameYear[arg0] = 1986.6;
    global.mGameGenre[arg0] = 64;
    global.mGameRealtime[arg0] = true;
    global.mGameMenuStyle[arg0] = 17;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 0;
    global.mGameMultiplayer[arg0] = true;
    global.mGameAttractModeTimer[arg0] = 800;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 40;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr43_SaveGame;
    global.mGameInitScript[arg0] = -1;
    global.mGameCleanupScript[arg0] = -1;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
