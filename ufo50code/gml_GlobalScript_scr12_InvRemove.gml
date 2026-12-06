function scr12_InvRemove(arg0)
{
    for (i = 0; i < o12__Game.invMax; i++)
    {
        if (o12__Game.inv[i] == arg0)
        {
            o12__Game.inv[i] = "";
            return true;
        }
    }
    
    return false;
}
