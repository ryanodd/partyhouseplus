function scr35_PlayerStatsInit()
{
    essence = 0;
    essenceShow = essence;
    statSTR = 5;
    statCON = 5;
    statWIS = 5;
    hpMax = 64;
    hp = hpMax;
    combatStartHp = hp;
    stamMax = 32 + ((statCON - 5) * 5);
    stam = stamMax;
    mpMax = 32 + ((statWIS - 5) * 5);
    mp = mpMax;
    attackPow = 4;
    attackPowCrit = 4;
    playerLevel = 0;
    isShielded = 0;
    isPoisoned = 0;
    isHasted = 0;
    isBurning = 0;
    isStone = 0;
    isFlying = 0;
    isFrozen = 0;
    isPowerful = 0;
    isSlowed = 0;
    isSilenced = 0;
    isInvisible = 0;
    isSlimed = 0;
    dodgeInputMode = 2;
}
