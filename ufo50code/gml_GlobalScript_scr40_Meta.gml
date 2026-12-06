function scr40_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_40");
    global.mGameID[arg0] = 40;
    global.mGameRoom[arg0] = rm40_Traps;
    global.mGameYear[arg0] = 1982.6;
    global.mGameGenre[arg0] = 5;
    global.mGameRealtime[arg0] = true;
    global.mGameMenuStyle[arg0] = -1;
    global.mGameIntroStyle[arg0] = 4;
    global.mGameLogoStyle[arg0] = 0;
    global.mGameMultiplayer[arg0] = false;
    global.mGameAttractModeTimer[arg0] = 0;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr40_SaveGame;
    global.mGameInitScript[arg0] = -1;
    global.mGameCleanupScript[arg0] = -1;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
