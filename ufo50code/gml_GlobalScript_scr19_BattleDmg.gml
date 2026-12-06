function scr19_BattleDmg(arg0, arg1, arg2, arg3, arg4)
{
    var ATK = arg0;
    var STR = arg1;
    var ELM = arg2;
    var oDEF = arg3;
    var oELM = arg4;
    var hitTest = scrIRandomRange(0, 99);
    var hit;
    
    if (hitTest < 5)
        hit = 0;
    else if (hitTest > 94)
        hit = 2;
    else
        hit = 1;
    
    if (hit == 0)
        return -1;
    
    var damageDeal = ATK + (ATK * (STR * 0.02));
    damageDeal *= 4;
    damageDeal *= (1 + (0.01 * scrIRandomRange(-5, 5)));
    criticalHit = false;
    
    if (hit == 2)
    {
        criticalHit = true;
        damageDeal *= 1.33;
    }
    
    elmBoost = 0;
    
    if (ELM == 0)
    {
        if (oELM == 1)
            elmBoost = 1;
        else if (oELM == 2)
            elmBoost = -1;
    }
    else if (ELM == 1)
    {
        if (oELM == 2)
            elmBoost = 1;
        else if (oELM == 0)
            elmBoost = -1;
    }
    else if (ELM == 2)
    {
        if (oELM == 0)
            elmBoost = 1;
        else if (oELM == 1)
            elmBoost = -1;
    }
    
    damageDeal *= (1 + (elmBoost * 0.33));
    damageDeal = damageDeal * 0.01 * (100 - oDEF);
    damageDeal = clamp(floor(damageDeal), 0, 9999);
    return damageDeal;
}
