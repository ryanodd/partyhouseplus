if ((scrInGame() && !global.attractModeLibrary) || global.paused)
{
    if (timer++ >= IDLE_TIME)
        game_restart();
    
    if (!global.attractMode)
        scrGetInputMerged();
    
    if (holdUp || holdDown || holdLeft || holdRight || fire1 || fire2 || pressStart)
        timer = 0;
}
else
{
    timer = 0;
}
