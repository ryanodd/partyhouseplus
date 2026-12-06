function scr46_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_46");
    global.mGameID[arg0] = 46;
    global.mGameRoom[arg0] = rm46_PhotoShoot01;
    global.mGameYear[arg0] = 1986.35;
    global.mGameGenre[arg0] = 34;
    global.mGameRealtime[arg0] = true;
    global.mGameMenuStyle[arg0] = 10;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 0;
    global.mGameMultiplayer[arg0] = true;
    global.mGameAttractModeTimer[arg0] = 800;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 90;
    global.mGameSaveScript[arg0] = scr46_SaveGame;
    global.mGameInitScript[arg0] = scr46_Init;
    global.mGameCleanupScript[arg0] = scr46_Cleanup;
    global.mGameTitleMusic[arg0] = bgm46_stingTitle;
    global.mGameTitleMusicLoop[arg0] = false;
}
