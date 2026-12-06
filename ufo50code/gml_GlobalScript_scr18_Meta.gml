function scr18_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_18");
    global.mGameID[arg0] = 18;
    global.mGameRoom[arg0] = rm18_Blokkle;
    global.mGameYear[arg0] = 1985.4;
    global.mGameGenre[arg0] = 8;
    global.mGameRealtime[arg0] = false;
    global.mGameMenuStyle[arg0] = 14;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 0;
    global.mGameMultiplayer[arg0] = false;
    global.mGameAttractModeTimer[arg0] = 2000;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr18_SaveGame;
    global.mGameInitScript[arg0] = -1;
    global.mGameCleanupScript[arg0] = scr18_Cleanup;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
