function scr50_GetCellY(arg0)
{
    var adjustedY = arg0 - o50_Game.COMBAT_TOP;
    var quantizedY = floor(adjustedY / o50_Game.COMBAT_RES);
    return quantizedY;
}
