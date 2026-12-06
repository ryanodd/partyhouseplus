switch (statePortrait)
{
    case PORTRAIT_STATIC:
        tPortrait = ++tPortrait % 3;
        
        if (tPortrait == 0)
        {
            stepPortrait++;
            stepPortrait %= 2;
        }
        
        break;
    
    case PORTRAIT_BONK:
        tPortrait = ++tPortrait % 15;
        
        if (tPortrait == 0)
        {
            statePortrait = PORTRAIT_DRIVE;
            
            if (instance_exists(player))
            {
                if (player.reverse)
                    statePortrait = PORTRAIT_REVERSE;
            }
        }
        
        break;
    
    case PORTRAIT_ON_FIRE:
        tPortrait = ++tPortrait % 5;
        
        if (tPortrait == 0)
        {
            if (stepPortrait < 2)
                stepPortrait++;
            else
                stepPortrait = 0;
        }
        
        break;
    
    case PORTRAIT_DROWN:
        if (stepPortrait < 3)
        {
            tPortrait = ++tPortrait % 15;
            
            if (tPortrait == 0)
                stepPortrait++;
        }
        
        break;
    
    case PORTRAIT_DELIVERY:
        tPortrait = ++tPortrait % 30;
        
        if (tPortrait == 0)
        {
            statePortrait = PORTRAIT_DRIVE;
            
            if (instance_exists(player))
            {
                if (player.reverse)
                    statePortrait = PORTRAIT_REVERSE;
            }
        }
        
        break;
}
