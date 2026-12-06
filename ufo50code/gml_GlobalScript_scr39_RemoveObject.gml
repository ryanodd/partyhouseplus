function scr39_RemoveObject(arg0)
{
    for (i = 0; i < o39__Game.invSizeMax; i++)
    {
        if (o39__Game.inv[i] == arg0)
        {
            o39__Game.inv[i] = "";
            break;
        }
    }
    
    o39__Game.invLastSlotFilled = 0;
    o39__Game.invNumItems = 0;
    
    for (i = 0; i < o39__Game.invSizeMax; i++)
    {
        if (o39__Game.inv[i] != "")
        {
            o39__Game.invLastSlotFilled = i;
            o39__Game.invNumItems++;
        }
    }
    
    if (arg0 == "THE ARMED CROSSBOW")
        o39__Game.firedCrossbow = 1;
    
    if (arg0 == "THE TEA TREE OIL")
        o39__Game.bowl_added_tea_oil = 1;
    else if (arg0 == "THE CIGAR BUTT")
        o39__Game.bowl_added_cigar = 1;
    else if (arg0 == "THE PEROXIDE")
        o39__Game.bowl_added_peroxide = 1;
}
