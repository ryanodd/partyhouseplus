function scr33_EnvironmentInteractions()
{
    if (!waterSafe && collision_circle(pX, pY, 64, o33_Water, false, false) != -4)
        nearWater = true;
    else
        nearWater = false;
    
    if (nearWater)
    {
        var waterHere = collision_circle(pX, pY, radius - 1, o33_Water, false, false);
        
        if (!onWater && waterHere != -4)
        {
            onWater = true;
            
            if (!ghost)
                scrFFrame(12);
            
            repeat (4)
            {
                var xPos = x + radius + scrIRandomRange(-12, 12);
                var yPos = y + radius + scrIRandomRange(-12, 12);
                
                if (!ghost)
                    scrFX(s33_Splash, 0.5, xPos, yPos);
            }
        }
        else if (onWater && waterHere == -4)
        {
            onWater = false;
        }
        
        if (!drowned && !waterSafe && position_meeting(pX, pY, o33_Water))
        {
            drowned = true;
            
            if (!ghost)
            {
                with (o33_Game)
                {
                    scrSfx(soundDiskInWater, 65, false, false);
                    damageThisTurn = true;
                }
            }
            
            vX = 0;
            vY = 0;
            mag = 0;
        }
    }
    
    if (!stopped && vX == 0 && vY == 0)
    {
        stopped = true;
    }
    else if (stopped && (vX != 0 || vY != 0))
    {
        stopped = false;
        
        if (onSand)
        {
            if (!sandSafe && !ghost)
            {
                with (o33_Game)
                    scrSfx(soundDiskInSand, 50);
            }
            
            repeat (4)
            {
                var xPos = x + radius + scrIRandomRange(-12, 12);
                var yPos = y + radius + scrIRandomRange(-12, 12);
                
                if (!ghost)
                    scrFX(s33_Dust, 0.5, xPos, yPos);
            }
        }
    }
    
    var sandHere = collision_circle(pX, pY, radius - 1, o33_Sand, false, true);
    
    if (!onSand && sandHere != -4)
    {
        onSand = true;
        
        if (!sandSafe)
        {
            if (!ghost)
            {
                with (o33_Game)
                    scrSfx(soundDiskInSand, 50);
            }
            
            fric = 0.8;
        }
        
        repeat (4)
        {
            var xPos = x + radius + scrIRandomRange(-12, 12);
            var yPos = y + radius + scrIRandomRange(-12, 12);
            
            if (!ghost)
                scrFX(s33_Dust, 0.5, xPos, yPos);
        }
    }
    else if (onSand && sandHere == -4)
    {
        fric = 0.95;
        onSand = false;
    }
}
