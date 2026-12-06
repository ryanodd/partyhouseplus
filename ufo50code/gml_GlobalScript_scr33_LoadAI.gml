function scr33_LoadAI(arg0)
{
    var diff = arg0;
    
    if (diff == DIFF_EXTRA_EASY)
    {
        aiRandomPickChance = 40;
        aiRotationAmount = 6;
        aiDegreesToSearch = 360;
        aiDegreesPerFrame = 1;
        aiErrorRange = 4;
        aiErrorChance = 35;
        aiBounceLimit = 1;
        aiArrowDenial = false;
    }
    else if (diff == DIFF_EASY)
    {
        aiRandomPickChance = 40;
        aiRotationAmount = 5;
        aiDegreesToSearch = 360;
        aiDegreesPerFrame = 1;
        aiErrorRange = 3;
        aiErrorChance = 30;
        aiBounceLimit = 1;
        aiArrowDenial = false;
    }
    else if (diff == DIFF_MEDIUM)
    {
        aiRandomPickChance = 33;
        aiRotationAmount = 2;
        aiDegreesToSearch = 360;
        aiDegreesPerFrame = 2;
        aiErrorRange = 2;
        aiErrorChance = 20;
        aiBounceLimit = 2;
        aiArrowDenial = false;
    }
    else if (diff == DIFF_HARD)
    {
        aiRandomPickChance = 10;
        aiRotationAmount = 1.5;
        aiDegreesToSearch = 360;
        aiDegreesPerFrame = 2;
        aiErrorRange = 1;
        aiErrorChance = 15;
        aiBounceLimit = 5;
        aiArrowDenial = false;
    }
    else if (diff == DIFF_FLAWLESS)
    {
        aiRandomPickChance = 0;
        aiRotationAmount = 1;
        aiDegreesToSearch = 360;
        aiDegreesPerFrame = 4;
        aiErrorRange = 1;
        aiErrorChance = 0;
        aiBounceLimit = 99;
        aiArrowDenial = false;
    }
}
