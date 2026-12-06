function scr12_ItemStatBonus(arg0, arg1)
{
    tempStat = 0;
    combinedStat = 0;
    
    if (arg1 == 0)
        combinedStat = scr12_ItemGetVal(party[arg0].rightHand, 0) + scr12_ItemGetVal(party[arg0].leftHand, 0);
    else if (arg1 == 1)
        combinedStat = scr12_ItemGetVal(party[arg0].neck, 0);
    else if (arg1 == 2)
        combinedStat = scr12_ItemGetVal(party[arg0].body, 0);
    else if (arg1 == 3)
        combinedStat = scr12_ItemGetVal(party[arg0].feet, 0);
    
    return combinedStat;
}
