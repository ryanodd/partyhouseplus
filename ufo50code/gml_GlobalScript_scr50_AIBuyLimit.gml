function scr50_AIBuyLimit(arg0, arg1)
{
    if (threatValue > 40)
        return 9999;
    
    var cast = arg0 + arg1;
    
    if (cast == 2)
        return 1;
    
    if (cast == 3)
        return 2;
    
    if (cast == 4)
        return 3;
    
    if (cast >= 5)
        return 9999;
    
    return 0;
}
