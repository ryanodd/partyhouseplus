function scr50_GetCellX(arg0)
{
    var adjustedX = arg0 - (o50_Game.COMBAT_LEFT + o50_Game.terrainX);
    var quantizedX = floor(adjustedX / o50_Game.COMBAT_RES);
    return quantizedX;
}
