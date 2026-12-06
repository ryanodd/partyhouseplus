function scr36_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_36");
    global.mGameID[arg0] = 36;
    global.mGameRoom[arg0] = rm36_PartyKing;
    global.mGameYear[arg0] = 1986.35;
    global.mGameGenre[arg0] = 128;
    global.mGameRealtime[arg0] = false;
    global.mGameMenuStyle[arg0] = 12;
    global.mGameIntroStyle[arg0] = 0;
    global.mGameLogoStyle[arg0] = 0;
    global.mGameMultiplayer[arg0] = true;
    global.mGameAttractModeTimer[arg0] = 800;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr36_SaveGame;
    global.mGameInitScript[arg0] = -1;
    global.mGameCleanupScript[arg0] = scr36_Cleanup;
    global.mGameTitleMusic[arg0] = -1;
    global.mGameTitleMusicLoop[arg0] = false;
}
