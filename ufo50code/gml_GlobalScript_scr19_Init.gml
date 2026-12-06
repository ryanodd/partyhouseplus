function scr19_Init()
{
    global.g19_spawnmode = 0;
    global.g19_spawnroom = -1;
    global.g19_xspawn = 1064;
    global.g19_yspawn = 56;
    global.g19_spawndir = 3;
    global.g19_level = 1;
    global.g19_experience = 0;
    global.g19_cash = 500;
    global.g19_maxDepth = 0;
    global.g19_pearlCount = 0;
    global.g19_pearlContent[0] = -1;
    global.g19_lizName[0] = scrString("lizard_name_1");
    global.g19_lizName[1] = scrString("lizard_name_2");
    global.g19_lizName[2] = scrString("lizard_name_3");
    global.g19_dataLoaded = false;
    global.g19_misty = false;
    
    for (var i = 0; i < 3; i++)
    {
        global.g19_alive[i] = true;
        global.g19_life[i] = 500;
    }
    
    for (var i = 0; i < 6; i++)
    {
        global.g19_invEquip[i] = -1;
        global.g19_invUses[i] = 0;
    }
    
    for (var i = 0; i < 8; i++)
        global.g19_relicStock[i] = 0;
    
    for (var i = 0; i < 12; i++)
        global.g19_doorOpen[i] = false;
    
    for (var i = 0; i < 100; i++)
    {
        global.g19_chestOpen[i] = false;
        global.g19_invStock[i] = 0;
    }
    
    for (var i = 0; i < 3; i++)
        global.g19_emblem[i] = false;
    
    global.g19_dsItem = ds_grid_create(100, 12);
    scr19_ItemData();
}
