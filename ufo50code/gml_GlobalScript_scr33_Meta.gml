function scr33_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_33");
    global.mGameID[arg0] = 33;
    global.mGameRoom[arg0] = rm33_DiscLords;
    global.mGameYear[arg0] = 1988.6;
    global.mGameGenre[arg0] = 128;
    global.mGameRealtime[arg0] = false;
    global.mGameMenuStyle[arg0] = 12;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 2;
    global.mGameMultiplayer[arg0] = true;
    global.mGameAttractModeTimer[arg0] = 800;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr33_SaveGame;
    global.mGameInitScript[arg0] = -1;
    global.mGameCleanupScript[arg0] = scr33_Cleanup;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
