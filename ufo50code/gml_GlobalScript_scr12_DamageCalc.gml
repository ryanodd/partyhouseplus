function scr12_DamageCalc(arg0, arg1, arg2)
{
    damage = (arg1 + rand(0, 3)) - arg2 - scr12_ItemStatBonus(arg0, ITEM_STAT_ARMOR);
    
    if (battleParty[arg0].defend)
    {
        if (arg2 == 0)
            damage -= 1;
        else
            damage -= arg2;
    }
    
    damage = ceil(damage);
    
    if (damage < 1)
        damage = 1;
}
