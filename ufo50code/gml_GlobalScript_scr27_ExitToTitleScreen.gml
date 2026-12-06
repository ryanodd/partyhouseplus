function scr27_ExitToTitleScreen()
{
    scrOpenCurrFile();
    var bottomScore = scrReadReal("HS 9 SCORE", 100);
    scrCloseCurrFile();
    
    if (myScore > bottomScore)
        scrHighscore(27, myScore, -1);
    
    scrExitToTitleScreen();
}
