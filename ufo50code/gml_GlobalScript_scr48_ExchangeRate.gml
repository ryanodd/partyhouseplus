function scr48_ExchangeRate(arg0, arg1, arg2)
{
    var res1 = arg0;
    var amt1 = arg1;
    var res2 = arg2;
    var rarity1 = resRarity[res1];
    var rarity2 = resRarity[res2];
    var amt2 = true_round(amt1 * power(2, rarity1 - rarity2));
    
    if (amt2 < 1)
        amt2 = 1;
    
    if (amt2 > RESOURCE_MAX)
        amt2 = RESOURCE_MAX;
    
    return amt2;
}
