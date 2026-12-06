function scr12_WarpSetDest(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11)
{
    if (arg0)
        room_goto(arg1);
    
    prevArea = arg2;
    area = arg3;
    areaX = arg4;
    areaY = arg5;
    areaWidth = arg6;
    areaHeight = arg7;
    
    for (i = 0; i < numPlayers; i++)
    {
        obj = party[i];
        obj.x = arg8;
        obj.y = arg9;
    }
    
    if (arg10)
        scr12_SetupShop(arg3);
    
    if (arg11)
        lastChurch = arg3;
    
    if (scr12_AreaIsTown(area))
        returnHorse = true;
    
    if (area == AREA_PLEASANT)
    {
        lastChurch = AREA_PLEASANT_CHURCH;
        latestTown = area;
    }
    else if (area == AREA_SANTONIO)
    {
        lastChurch = AREA_SANTONIO_CHURCH;
        latestTown = area;
    }
    else if (area == AREA_HESTON)
    {
        if (storyHornHead == 2)
        {
            lastChurch = AREA_HESTON_CHURCH;
            latestTown = area;
        }
    }
    else if (area == AREA_AUSTER)
    {
        lastChurch = AREA_AUSTER_CHURCH;
        latestTown = area;
    }
    else if (area == AREA_RIOVALLE)
    {
        lastChurch = AREA_RIOVALLE_CHURCH;
        latestTown = area;
    }
    else if (area == AREA_ELPASAJE)
    {
        lastChurch = AREA_RIOVALLE_CHURCH;
        latestTown = AREA_RIOVALLE;
    }
    else if (area == AREA_LAWBUCK)
    {
        lastChurch = AREA_LAWBUCK_CHURCH;
        latestTown = area;
    }
    else if (area == AREA_FRANCESCO_OUTSIDE)
    {
        lastChurch = AREA_FRANCESCO_INSIDE;
        latestTown = area;
    }
}
