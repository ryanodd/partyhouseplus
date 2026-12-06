function scr42_AIConfig()
{
    aimForGoalOdds = [8, 8, 16];
    weaponOdds = [1, 2, 4];
    weaponAltOdds = [1, 2, 4];
    weaponRandOdds = [2, 1, 0.5];
    meleeOdds = [2, 4, 8];
    blockTimeThreshold = [176, 120, 64];
    recoveryExploitOdds = [1.5, 3, 7];
    blockRect = scr42_DefineRect(id, -48, -32, 48, 32);
    
    if (o42_Game.char[0] == o42_Game.CHAR_DONKUS)
        blockRect = scr42_DefineRect(id, -48, 0, 48, 64);
    
    blockEarlyOdds = [0.5, 1, 2];
    earlyBlockTime = [40, 40, 40];
    blockSmartOdds = [-1, -1, 15];
    meleeTimeThreshold = [13, 13, 13];
    mineClearOdds = [10, 20, 40];
    mineRect = scr42_DefineRect(id, 0, 8, 24, 16);
    mineAvoidOdds = [16, 32, 65];
}
