function scr13_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_13");
    global.mGameID[arg0] = 13;
    global.mGameRoom[arg0] = rm13_TrainRobbery;
    global.mGameYear[arg0] = 1987.05;
    global.mGameGenre[arg0] = 132;
    global.mGameRealtime[arg0] = true;
    global.mGameMenuStyle[arg0] = 12;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 1;
    global.mGameMultiplayer[arg0] = true;
    global.mGameAttractModeTimer[arg0] = 800;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 60;
    global.mGameSaveScript[arg0] = scr13_SaveGame;
    global.mGameInitScript[arg0] = -1;
    global.mGameCleanupScript[arg0] = scr13_Cleanup;
    global.mGameTitleMusic[arg0] = bgm00_lonestar_stingTitle;
    global.mGameTitleMusicLoop[arg0] = false;
}
