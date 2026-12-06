function scr12_Meta(arg0)
{
    global.mGameTitle[arg0] = "GRIMSTONE";
    global.mGameID[arg0] = 12;
    global.mGameRoom[arg0] = rm12_Cowboys;
    global.mGameYear[arg0] = 1988.5;
    global.mGameGenre[arg0] = 16;
    global.mGameMenuStyle[arg0] = 1;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 2;
    global.mGameMultiplayer[arg0] = false;
    global.mGameAttractModeTimer[arg0] = 1200;
    global.mGameTitleDropTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 60;
    global.mGameSaveScript[arg0] = scr12_SaveGame;
    global.mGameInitScript[arg0] = -1;
    global.mGameCleanupScript[arg0] = scr12_Cleanup;
    global.mGameTitleMusic[arg0] = bgm00_lonestar_stingTitle;
    global.mGameTitleMusicLoop[arg0] = false;
}
