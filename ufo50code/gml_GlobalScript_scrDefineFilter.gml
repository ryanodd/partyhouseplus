function scrDefineFilter()
{
    var n = 0;
    global.SORT_YEAR = n;
    global.SORT_DISPLAY_NAME[n] = scrString("filter_name_year");
    n++;
    global.SORT_MULTIPLAYER = n;
    global.SORT_DISPLAY_NAME[n] = scrString("filter_name_player");
    n++;
    global.SORT_NAME = n;
    global.SORT_DISPLAY_NAME[n] = scrString("filter_name_name");
    n++;
    global.SORT_PILLAR_START = n;
    
    for (var i = 0; i < global.NUM_PILLARS; i++)
    {
        global.SORT_DISPLAY_NAME[n] = global.PILLAR_NAMES[i];
        n++;
    }
    
    global.SORT_PILLAR_END = n - 1;
    
    if (!global.arcadeCabinetMode)
    {
        global.SORT_PLAYTIME = n;
        global.SORT_DISPLAY_NAME[n] = scrString("filter_name_playtime");
        n++;
    }
    else
    {
        global.SORT_PLAYTIME = -1;
    }
    
    if (!global.arcadeCabinetMode)
    {
        global.SORT_PROGRESS = n;
        global.SORT_DISPLAY_NAME[n] = scrString("filter_name_progress");
        n++;
    }
    else
    {
        global.SORT_PROGRESS = -1;
    }
    
    if (!global.arcadeCabinetMode)
    {
        global.SORT_FAVORITE = n;
        global.SORT_DISPLAY_NAME[n] = scrString("filter_name_fav");
        n++;
    }
    else
    {
        global.SORT_FAVORITE = -1;
    }
    
    global.SORT_RANDOM = n;
    global.SORT_DISPLAY_NAME[n] = scrString("filter_name_random");
    n++;
    
    if (!global.arcadeCabinetMode)
    {
        global.SORT_PET = n;
        global.SORT_DISPLAY_NAME[n] = scrString("filter_name_garden");
        n++;
    }
    else
    {
        global.SORT_PET = -1;
    }
    
    global.SORT_TOTAL = n;
}
