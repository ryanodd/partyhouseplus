function scr31_Init()
{
    global.g31_cheat = false;
    global.g31_intro = true;
    global.g31_life = array_create(2, 3);
    global.g31_shotcount = 0;
    global.g31_deathcount = 0;
    global.g31_level = 0;
    global.g31_map = 0;
    global.g31_ticket = 0;
    
    for (var i = 0; i < 2; i++)
    {
        for (var j = 0; j < 5; j++)
            global.g31_powerup[i][j] = 0;
    }
    
    global.g31_furthestStage = 1;
    global.g31_fewestDeaths = 99;
    global.g31_ticketsFound = 0;
    global.g31_mostTicketsFound = 0;
    global.g31_power1 = 0;
    global.g31_power2 = 0;
    global.g31_power3 = 0;
    global.g31_power4 = 0;
    global.g31_power5 = 0;
}
