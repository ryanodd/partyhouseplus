function scr51_SetArea()
{
    var _areaID = scr51_GetArea(pX, pY);
    areaX = AREA_X[_areaID];
    areaY = AREA_Y[_areaID];
    areaWidth = AREA_WIDTH[_areaID];
    areaHeight = AREA_HEIGHT[_areaID];
    areaName = AREA_NAME[_areaID];
    areaID = _areaID;
}
