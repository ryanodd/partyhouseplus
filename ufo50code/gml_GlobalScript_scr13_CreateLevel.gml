function scr13_CreateLevel(arg0)
{
    var lev = instance_create(0, 0, o13_StructLevel);
    lev.missionName = "";
    lev.missionText = "";
    lev.missionTip = "";
    
    for (var i = 0; i < MAX_CARS; i++)
        lev.material[i] = MAT_METAL;
    
    lev.moneyGoal = GOAL_MONEY;
    lev.timeLimit = 10 * TURN_SECONDS;
    lev.starGoal = 5 * TURN_SECONDS;
    lev.killMission = KILL_NONE;
    lev.bulletAmount = 10;
    lev.theme = THEME_TRAIN;
    lev.map = false;
    lev.secretPowerUp = scrIRandomRange(1, 6);
    lev.previewY = 152;
    lev.horse = false;
    lev.horseRider = s13_Maria;
    
    if (arg0)
        levels[arg0] = lev;
    
    return lev;
}
