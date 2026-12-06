function scr46_RandomPlayer()
{
    var pRand = -4;
    var pNum = instance_number(oPlayer);
    
    if (pNum == 1)
        pRand = instance_find(oPlayer, 0);
    else if (pNum == 2)
        pRand = instance_find(oPlayer, scrChoose(0, 1));
    
    return pRand;
}
