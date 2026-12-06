function scr23_Init()
{
    global.g23_menu = true;
    global.g23_currStage = 0;
    global.g23_playerGolfer[0] = 0;
    global.g23_playerGolfer[1] = 0;
    
    for (var i = 0; i < 10; i++)
        global.g23_scoreArray[i] = 0;
    
    for (var i = 0; i < 7; i++)
        global.g23_golferUsage[i] = 0;
    
    global.g23_bestScore = 255;
    global.g23_holeInOnes = 0;
    global.g23_mostHoleInOnes = 0;
}
