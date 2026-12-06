function scr51_GetArea(arg0, arg1)
{
    var _areaID = 0;
    
    with (o51_Game)
    {
        for (var i = 0; i < NUM_AREAS; i++)
        {
            if (arg0 >= AREA_X[i] && arg0 < (AREA_X[i] + AREA_WIDTH[i]) && arg1 >= AREA_Y[i] && arg1 < (AREA_Y[i] + AREA_HEIGHT[i]))
                _areaID = i;
        }
    }
    
    return _areaID;
}
