function scr39_Meta(arg0)
{
    global.mGameTitle[arg0] = scrString("game_name_39");
    global.mGameID[arg0] = 39;
    global.mGameRoom[arg0] = rm39_NightManor;
    global.mGameYear[arg0] = 1988.7;
    global.mGameGenre[arg0] = 9;
    global.mGameRealtime[arg0] = false;
    global.mGameMenuStyle[arg0] = 1;
    global.mGameIntroStyle[arg0] = 2;
    global.mGameLogoStyle[arg0] = 2;
    global.mGameMultiplayer[arg0] = false;
    global.mGameAttractModeTimer[arg0] = 0;
    global.mGameTitleSlideStyle[arg0] = 0;
    global.mGameTitleSlideTime[arg0] = 0;
    global.mGameTitleInputPauseTime[arg0] = 0;
    global.mGameSaveScript[arg0] = scr39_SaveGame;
    global.mGameInitScript[arg0] = -1;
    global.mGameCleanupScript[arg0] = -1;
    global.mGameTitleMusic[arg0] = bgm39_title;
    global.mGameTitleMusicLoop[arg0] = true;
}
