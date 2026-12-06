function scr12_InvCheckFor(arg0)
{
    for (i = 0; i < o12__Game.invMax; i++)
    {
        if (o12__Game.inv[i] == arg0)
            return true;
    }
    
    return false;
}
