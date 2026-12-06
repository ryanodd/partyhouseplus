function scr39_CombineObjects(arg0, arg1)
{
    for (i = 0; i < o39__Game.invSizeMax; i++)
    {
        if (o39__Game.inv[i] == arg0)
        {
            o39__Game.inv[i] = arg1;
            o39__Game.invNewestSlotFilled = i;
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
    
    with (o39__Game)
    {
        alarm[0] = 10;
        newItemBlinkTimer = newItemBlinkTimerMax;
    }
    
    scr39_RecordItem(arg1);
    scrSaveGame(0);
}
