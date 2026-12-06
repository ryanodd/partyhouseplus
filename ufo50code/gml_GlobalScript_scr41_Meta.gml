function scr41_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_41");
    global.mGameID[arg0] = 41;
    global.mGameRoom[arg0] = rm41_Regular;
    global.mGameYear[arg0] = 1989.1;
    global.mGameGenre[arg0] = 5;
    global.mGameRealtime[arg0] = true;
    global.mGameMenuStyle[arg0] = 1;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 2;
    global.mGameMultiplayer[arg0] = false;
    global.mGameAttractModeTimer[arg0] = 1200;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr41_SaveGame;
    global.mGameInitScript[arg0] = scr41_Init;
    global.mGameCleanupScript[arg0] = scr41_Cleanup;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
