if (scrOnScreen())
    saveState[0] = 1;

if (saveState[0] == 1)
{
    if (verify(o51_Game) && o51_Game.areaID != o51_Game.AREA_HALLWAY_1)
        saveState[0] = 2;
}
