function scr45_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_45");
    global.mGameID[arg0] = 45;
    global.mGameRoom[arg0] = rm45_CyberOwlsIntro;
    global.mGameYear[arg0] = 1989.55;
    global.mGameGenre[arg0] = 164;
    global.mGameRealtime[arg0] = true;
    global.mGameMenuStyle[arg0] = 0;
    global.mGameIntroStyle[arg0] = 2;
    global.mGameLogoStyle[arg0] = 2;
    global.mGameMultiplayer[arg0] = false;
    global.mGameAttractModeTimer[arg0] = 800;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 40;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr45_SaveGame;
    global.mGameInitScript[arg0] = scr45_Init;
    global.mGameCleanupScript[arg0] = scr45_Cleanup;
    global.mGameDepthScript[arg0] = -1;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
