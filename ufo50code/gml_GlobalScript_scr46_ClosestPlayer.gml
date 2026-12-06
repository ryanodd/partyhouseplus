function scr46_ClosestPlayer(arg0, arg1)
{
    var pClose = -4;
    var pNum = instance_number(oPlayer);
    
    if (pNum == 1)
        pClose = instance_find(oPlayer, 0);
    else if (pNum == 2)
        pClose = instance_nearest(arg0, arg1, oPlayer);
    
    return pClose;
}
