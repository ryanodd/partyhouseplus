function scrInGame()
{
    if (global.currGame >= 1 && global.currGame <= global.NUM_GAMES)
        return true;
    else
        return false;
}
