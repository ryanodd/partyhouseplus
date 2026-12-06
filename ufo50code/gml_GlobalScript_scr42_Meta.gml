function scr42_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_42");
    global.mGameID[arg0] = 42;
    global.mGameRoom[arg0] = rm42_PlatformGladiators;
    global.mGameYear[arg0] = 1988.02;
    global.mGameGenre[arg0] = 68;
    global.mGameRealtime[arg0] = true;
    global.mGameMenuStyle[arg0] = 9;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 2;
    global.mGameMultiplayer[arg0] = true;
    global.mGameAttractModeTimer[arg0] = 800;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 80;
    global.mGameTitleInputPauseTime[arg0] = 140;
    global.mGameSaveScript[arg0] = scr42_SaveGame;
    global.mGameInitScript[arg0] = -1;
    global.mGameCleanupScript[arg0] = scr42_Cleanup;
    global.mGameTitleMusic[arg0] = bgm42_stingTitle;
    global.mGameTitleMusicLoop[arg0] = false;
}
