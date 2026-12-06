if (saveState[0] == 0)
{
    if (scrOnScreen())
        saveState[0] = 1;
}
else if (saveState[0] == 1)
{
    if (verify(o51_Game) && o51_Game.areaID != o51_Game.AREA_CLOSET && o51_Game.areaID != o51_Game.AREA_HALLWAY_1)
        saveState[0] = 2;
}
else if (saveState[0] == 2)
{
    var _seenChun = false;
    
    with (o51_BenediktChun)
    {
        if (scrOnScreen())
            _seenChun = true;
    }
    
    if (_seenChun)
        saveState[0] = 3;
}

with (o51_BenediktChunWorking)
{
    if (scrOnScreen())
        other.saveState[0] = 3;
}
