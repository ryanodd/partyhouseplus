function scr02_GetSprite(arg0, arg1)
{
    var unitType = arg0;
    var unitState = arg1;
    
    if (unitType == RED_GRUNTS)
    {
        if (unitState == 0)
            return s02_Grunt;
        else if (unitState == 1)
            return s02_GruntAttack;
    }
    else if (unitType == RED_ARCHERS)
    {
        if (unitState == 0)
            return s02_Archer;
    }
    else if (unitType == RED_CAVALRY)
    {
        if (unitState == 0)
            return s02_Cavalry;
    }
    else if (unitType == RED_ASSASSINS)
    {
        if (unitState == 0)
            return s02_Assassin;
    }
    else if (unitType == RED_SPEARMEN)
    {
        if (unitState == 0)
            return s02_Spearman;
        else if (unitState == 1)
            return s02_SpearmanStabbing;
    }
    else if (unitType == RED_KAMIKAZE)
    {
        if (unitState == 0)
            return s02_Kamikaze;
    }
    else if (unitType == RED_SHIELDMEN)
    {
        if (unitState == 0)
            return s02_Shield;
        else if (unitState == 1)
            return s02_ShieldLess;
    }
    else if (unitType == RED_HERO)
    {
        if (unitState == 0)
            return s02_Hero;
        else if (unitState == 1)
            return s02_HeroStabbing;
    }
    else if (unitType == BLUE_GRUNTS)
    {
        if (unitState == 0)
            return s02_GruntB;
        else if (unitState == 1)
            return s02_GruntAttackB;
    }
    else if (unitType == BLUE_ARCHERS)
    {
        if (unitState == 0)
            return s02_ArcherB;
    }
    else if (unitType == BLUE_CAVALRY)
    {
        if (unitState == 0)
            return s02_CavalryB;
    }
    else if (unitType == BLUE_ASSASSINS)
    {
        if (unitState == 0)
            return s02_AssassinB;
    }
    else if (unitType == BLUE_SPEARMEN)
    {
        if (unitState == 0)
            return s02_SpearmanB;
        else if (unitState == 1)
            return s02_SpearmanStabbingB;
    }
    else if (unitType == BLUE_KAMIKAZE)
    {
        if (unitState == 0)
            return s02_KamikazeB;
    }
    else if (unitType == BLUE_SHIELDMEN)
    {
        if (unitState == 0)
            return s02_ShieldB;
        else if (unitState == 1)
            return s02_ShieldLessB;
    }
    else if (unitType == BLUE_HERO)
    {
        if (unitState == 0)
            return s02_HeroB;
        else if (unitState == 1)
            return s02_HeroStabbingB;
    }
}
