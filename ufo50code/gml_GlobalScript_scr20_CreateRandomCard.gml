function scr20_CreateRandomCard(arg0, arg1)
{
    var rName = "";
    var rCard = -4;
    
    while (true)
    {
        if (arg0 == 0)
        {
            var r = scrIRandomRange(0, 3);
            
            switch (r)
            {
                case 0:
                    rName = "RUN";
                    break;
                
                case 1:
                    rName = "SHOOT";
                    break;
                
                case 2:
                    rName = "HOP";
                    break;
                
                case 3:
                    rName = "LOB";
                    break;
            }
        }
        
        if (arg0 == 1)
        {
            var r = scrIRandomRange(0, 8);
            
            switch (r)
            {
                case 0:
                    rName = "DASH";
                    break;
                
                case 1:
                    rName = "SPRINT";
                    break;
                
                case 2:
                    rName = "JUMP";
                    break;
                
                case 3:
                    rName = "BLAST";
                    break;
                
                case 4:
                    rName = "SNIPE";
                    break;
                
                case 5:
                    rName = "THROW";
                    break;
                
                case 6:
                    rName = "RESUPPLY";
                    break;
                
                case 7:
                    rName = "SHIFT";
                    break;
                
                case 8:
                    rName = "COLLECT";
                    break;
            }
        }
        
        if (arg0 == 2)
        {
            var r = scrIRandomRange(0, 32);
            
            switch (r)
            {
                case 0:
                    rName = "ZOOM";
                    break;
                
                case 1:
                    rName = "VAULT";
                    break;
                
                case 2:
                    rName = "ANNIHILATE";
                    break;
                
                case 3:
                    rName = "LAUNCH";
                    break;
                
                case 4:
                    rName = "BARRAGE";
                    break;
                
                case 5:
                    rName = "ACCELERATE";
                    break;
                
                case 6:
                    rName = "WARP";
                    break;
                
                case 7:
                    rName = "TRANSPORT";
                    break;
                
                case 8:
                    rName = "POWER UP";
                    break;
                
                case 9:
                    rName = "DETONATE";
                    break;
                
                case 10:
                    rName = "MAXIMIZE";
                    break;
                
                case 11:
                    rName = "ERUPT";
                    break;
                
                case 12:
                    rName = "INTENSIFY";
                    break;
                
                case 13:
                    rName = "DIG";
                    break;
                
                case 14:
                    rName = "DEVOLVE";
                    break;
                
                case 15:
                    rName = "SPRAY";
                    break;
                
                case 16:
                    rName = "REPLENISH";
                    break;
                
                case 17:
                    rName = "RECHARGE";
                    break;
                
                case 18:
                    rName = "RADIATE";
                    break;
                
                case 19:
                    rName = "BOMBARD";
                    break;
                
                case 20:
                    rName = "INVERT";
                    break;
                
                case 21:
                    rName = "BURST";
                    break;
                
                case 22:
                    rName = "TRAVERSE";
                    break;
                
                case 23:
                    rName = "AIM";
                    break;
                
                case 24:
                    rName = "TUNNEL";
                    break;
                
                case 25:
                    rName = "SCATTER";
                    break;
                
                case 26:
                    rName = "ENGAGE";
                    break;
                
                case 27:
                    rName = "MANEUVER";
                    break;
                
                case 28:
                    rName = "BLITZ";
                    break;
                
                case 29:
                    rName = "FLIT";
                    break;
                
                case 30:
                    rName = "REPLENISH";
                    break;
                
                case 31:
                    rName = "INVERT";
                    break;
                
                case 32:
                    rName = "LAUNCH";
                    break;
            }
        }
        
        if (arg0 == -1)
        {
            var r = scrIRandomRange(0, 50);
            
            switch (r)
            {
                case 0:
                    rName = "DASH";
                    break;
                
                case 1:
                    rName = "SPRINT";
                    break;
                
                case 2:
                    rName = "JUMP";
                    break;
                
                case 3:
                    rName = "BLAST";
                    break;
                
                case 4:
                    rName = "SNIPE";
                    break;
                
                case 5:
                    rName = "THROW";
                    break;
                
                case 6:
                    rName = "RESUPPLY";
                    break;
                
                case 7:
                    rName = "SHIFT";
                    break;
                
                case 8:
                    rName = "COLLECT";
                    break;
                
                case 9:
                    rName = "ZOOM";
                    break;
                
                case 10:
                    rName = "VAULT";
                    break;
                
                case 11:
                    rName = "ANNIHILATE";
                    break;
                
                case 12:
                    rName = "LAUNCH";
                    break;
                
                case 13:
                    rName = "BARRAGE";
                    break;
                
                case 14:
                    rName = "ACCELERATE";
                    break;
                
                case 15:
                    rName = "WARP";
                    break;
                
                case 16:
                    rName = "TRANSPORT";
                    break;
                
                case 17:
                    rName = "POWER UP";
                    break;
                
                case 18:
                    rName = "DETONATE";
                    break;
                
                case 19:
                    rName = "MAXIMIZE";
                    break;
                
                case 20:
                    rName = "ERUPT";
                    break;
                
                case 21:
                    rName = "INTENSIFY";
                    break;
                
                case 22:
                    rName = "DIG";
                    break;
                
                case 23:
                    rName = "DEVOLVE";
                    break;
                
                case 24:
                    rName = "SPRAY";
                    break;
                
                case 25:
                    rName = "REPLENISH";
                    break;
                
                case 26:
                    rName = "RECHARGE";
                    break;
                
                case 27:
                    rName = "RADIATE";
                    break;
                
                case 28:
                    rName = "BOMBARD";
                    break;
                
                case 29:
                    rName = "INVERT";
                    break;
                
                case 30:
                    rName = "BURST";
                    break;
                
                case 31:
                    rName = "TRAVERSE";
                    break;
                
                case 32:
                    rName = "AIM";
                    break;
                
                case 33:
                    rName = "TUNNEL";
                    break;
                
                case 34:
                    rName = "SCATTER";
                    break;
                
                case 35:
                    rName = "ENGAGE";
                    break;
                
                case 36:
                    rName = "MANEUVER";
                    break;
                
                case 37:
                    rName = "BLITZ";
                    break;
                
                case 38:
                    rName = "FLIT";
                    break;
                
                case 39:
                    rName = "REPLENISH";
                    break;
                
                case 40:
                    rName = "INVERT";
                    break;
                
                case 41:
                    rName = "LAUNCH";
                    break;
                
                case 42:
                    rName = "DASH";
                    break;
                
                case 43:
                    rName = "SPRINT";
                    break;
                
                case 44:
                    rName = "JUMP";
                    break;
                
                case 45:
                    rName = "BLAST";
                    break;
                
                case 46:
                    rName = "SNIPE";
                    break;
                
                case 47:
                    rName = "THROW";
                    break;
                
                case 48:
                    rName = "RESUPPLY";
                    break;
                
                case 49:
                    rName = "SHIFT";
                    break;
                
                case 50:
                    rName = "COLLECT";
                    break;
            }
        }
        
        rCard = scr20_CreateCard(rName);
        
        if (verify(rCard))
        {
            if (rCard.playerCount == PC_BOTH || rCard.playerCount == arg1)
                break;
        }
        
        with (rCard)
            instance_destroy();
    }
    
    return rCard;
}
