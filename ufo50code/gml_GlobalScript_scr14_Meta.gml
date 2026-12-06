function scr14_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_14");
    global.mGameID[arg0] = 14;
    global.mGameRoom[arg0] = rm14_QuibbleRace;
    global.mGameYear[arg0] = 1989.3;
    global.mGameGenre[arg0] = 384;
    global.mGameRealtime[arg0] = false;
    global.mGameMenuStyle[arg0] = 5;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 2;
    global.mGameMultiplayer[arg0] = true;
    global.mGameAttractModeTimer[arg0] = 3360;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr14_SaveGame;
    global.mGameInitScript[arg0] = -1;
    global.mGameCleanupScript[arg0] = scr14_Cleanup;
    global.mGameTitleMusic[arg0] = bgm14_title;
    global.mGameTitleMusicLoop[arg0] = true;
}
