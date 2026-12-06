function scr22_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_22");
    global.mGameID[arg0] = 22;
    global.mGameRoom[arg0] = rm22_BushidoBall;
    global.mGameYear[arg0] = 1985.3;
    global.mGameGenre[arg0] = 64;
    global.mGameRealtime[arg0] = true;
    global.mGameMenuStyle[arg0] = 6;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 0;
    global.mGameMultiplayer[arg0] = true;
    global.mGameAttractModeTimer[arg0] = 800;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 60;
    global.mGameSaveScript[arg0] = scr22_SaveGame;
    global.mGameInitScript[arg0] = scr22_Init;
    global.mGameCleanupScript[arg0] = scr22_Cleanup;
    global.mGameTitleMusic[arg0] = bgm22_stingTitle;
    global.mGameTitleMusicLoop[arg0] = false;
}
