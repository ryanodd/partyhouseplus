function scr24_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_24");
    global.mGameID[arg0] = 24;
    global.mGameRoom[arg0] = rm24_Rakshasa;
    global.mGameYear[arg0] = 1988.3;
    global.mGameGenre[arg0] = 4;
    global.mGameRealtime[arg0] = true;
    global.mGameMenuStyle[arg0] = 3;
    global.mGameIntroStyle[arg0] = 2;
    global.mGameLogoStyle[arg0] = 2;
    global.mGameMultiplayer[arg0] = false;
    global.mGameAttractModeTimer[arg0] = 800;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr24_SaveGame;
    global.mGameInitScript[arg0] = scr24_Init;
    global.mGameCleanupScript[arg0] = -1;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
