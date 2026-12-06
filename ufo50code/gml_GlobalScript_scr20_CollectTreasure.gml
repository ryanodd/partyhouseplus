function scr20_CollectTreasure(arg0, arg1)
{
    var treasurePickup = scr20_GetBoardCount(PIECE_TREASURE, arg0, arg1);
    
    if (treasurePickup > 0)
    {
        mute(soundAntiEnergyCollect);
        scrSfx(soundEnergyCollect, 50);
        var treasureBefore = treasure[cp];
        treasure[cp] += treasurePickup;
        
        if (numPlayers == 1 && treasureBefore < 2 && treasure[cp] >= 2)
        {
            scrSfx(soundUnlock, 80);
            
            if (!taughtHowToUpgrade)
            {
                scrMessageSet(scrStringExt("new_modules_1", "{D}", 24, 0));
                msgInputs = true;
                taughtHowToUpgrade = true;
                hasUpgraded = true;
            }
            else
            {
                scrMessageSet(scrStringExt("new_modules_2", 0, 24, 0));
                msgInputs = false;
            }
        }
        
        scr20_DeleteBoard(PIECE_TREASURE, arg0, arg1);
        
        if (treasure[cp] > TREASURE_MAX)
            treasure[cp] = TREASURE_MAX;
    }
    
    treasurePickup = scr20_GetBoardCount(PIECE_ANTI_TREASURE, arg0, arg1);
    
    if (treasurePickup > 0)
    {
        mute(soundEnergyCollect);
        scrSfx(soundAntiEnergyCollect, 50);
        treasure[cp] -= treasurePickup;
        scr20_DeleteBoard(PIECE_ANTI_TREASURE, arg0, arg1);
        
        if (treasure[cp] < 0)
            treasure[cp] = 0;
    }
    
    return true;
}
