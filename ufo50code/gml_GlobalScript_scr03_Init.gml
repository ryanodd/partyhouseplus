function scr03_Init()
{
    global.g03_score = 0;
    global.g03_lives = 3;
    global.g03_gardenThresh = 15;
    
    if (global.cheatID == 1)
        global.g03_lives = 0;
    
    global.g03_timeSec = 0;
    global.g03_timeMin = 0;
    global.g03_bonus = 0;
    global.g03_justLaunched = true;
    global.g03_totalFuelUse = 0;
    global.g03_highestShipCount = 0;
    global.g03_totalCrashes = 0;
}
