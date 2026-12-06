function scr02_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_2");
    global.mGameID[arg0] = 2;
    global.mGameRoom[arg0] = rm02_Armies;
    global.mGameYear[arg0] = 1984.5;
    global.mGameGenre[arg0] = 130;
    global.mGameRealtime[arg0] = true;
    global.mGameMenuStyle[arg0] = 12;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 0;
    global.mGameMultiplayer[arg0] = true;
    global.mGameAttractModeTimer[arg0] = 800;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr02_SaveGame;
    global.mGameInitScript[arg0] = -1;
    global.mGameCleanupScript[arg0] = scr02_Cleanup;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
