function scr20_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_20");
    global.mGameID[arg0] = 20;
    global.mGameRoom[arg0] = rm20_ArenaRun;
    global.mGameYear[arg0] = 1983.1;
    global.mGameGenre[arg0] = 136;
    global.mGameRealtime[arg0] = false;
    global.mGameMenuStyle[arg0] = 2;
    global.mGameIntroStyle[arg0] = 1;
    global.mGameLogoStyle[arg0] = 0;
    global.mGameMultiplayer[arg0] = true;
    global.mGameAttractModeTimer[arg0] = 400;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr20_SaveGame;
    global.mGameInitScript[arg0] = -1;
    global.mGameCleanupScript[arg0] = -1;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
