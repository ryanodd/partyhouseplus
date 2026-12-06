function scr42_AIGatherData()
{
    if (o42_Game.NUM_FIGHTERS == 3)
        opp = o42_Game.fighter[0];
    else
        opp = o42_Game.fighter[!fightID];
    
    if (verify(opp))
    {
        oppX = opp.x;
        oppY = opp.y;
        
        if (oppX < 192)
            oppQuadX = 0;
        else
            oppQuadX = 1;
        
        if (oppY < 100)
            oppQuadY = 0;
        else
            oppQuadY = 1;
        
        if (x < oppX)
            faceOpponent = RIGHT;
        else
            faceOpponent = LEFT;
    }
    else
    {
        opp = -4;
        oppX = 192;
        oppY = 108;
        faceOpponent = faceDirection;
    }
    
    closestWeapon = -4;
    closestDistance = 99999;
    
    with (o42__Weapon)
    {
        if (harm == HARM_ALL || (harm == HARM_SELF && fightID == other.fightID) || (harm == HARM_OTHER && fightID != other.fightID))
        {
            var dist = point_distance(x, y, other.x, other.y);
            
            if (dist < other.closestDistance)
            {
                other.closestDistance = dist;
                other.closestWeapon = id;
            }
        }
    }
    
    willHit = false;
    
    if (verify(closestWeapon))
    {
        var playerLeft = bbox_left;
        var playerRight = bbox_right;
        var playerTop = bbox_top;
        var playerBot = bbox_bottom;
        var playerDeltaX = deltaX;
        var playerDeltaY = deltaY;
        
        with (closestWeapon)
        {
            var weaponLeft = bbox_left;
            var weaponRight = bbox_right;
            var weaponTop = bbox_top;
            var weaponBot = bbox_bottom;
            var weaponDeltaX = deltaX;
            var weaponDeltaY = deltaY;
            
            repeat (12)
            {
                if (rectangle_in_rectangle(weaponLeft, weaponTop, weaponRight, weaponBot, playerLeft, playerTop, playerRight, playerBot))
                    other.willHit = true;
                
                weaponLeft += deltaX;
                weaponRight += weaponDeltaX;
                weaponTop += deltaY;
                weaponBot += weaponDeltaY;
                weaponDeltaY += GRAVITY;
                
                if (weaponDeltaY >= TERMINAL_VELOCITY)
                    weaponDeltaY = TERMINAL_VELOCITY;
                
                playerLeft += other.deltaX;
                playerRight += playerDeltaX;
                playerTop += other.deltaY;
                playerBot += playerDeltaY;
                playerDeltaY += other.GRAVITY;
                
                if (playerDeltaY >= other.TERMINAL_VELOCITY)
                    playerDeltaY = other.TERMINAL_VELOCITY;
            }
        }
    }
    
    closestRing = -4;
    closestRingDistance = 99999;
    ringAvail = false;
    
    with (o42_Ring)
    {
        other.ringAvail = true;
        var dist = point_distance(x, y, other.x, other.y);
        
        if (dist < other.closestRingDistance)
        {
            other.closestRingDistance = dist;
            other.closestRing = id;
        }
    }
    
    weaponAvail = true;
    
    with (o42__Weapon)
    {
        if (fightID == other.fightID)
        {
            if (!deflected || !o42_Game.FASTER_WEAPONS)
                other.weaponAvail = false;
        }
    }
    
    with (o42_ExplosionBig)
    {
        if (fightID == other.fightID && !o42_Game.FASTER_WEAPONS)
            other.weaponAvail = false;
    }
    
    with (o42__FX)
    {
        if (fightID == other.fightID && !o42_Game.FASTER_WEAPONS)
            other.weaponAvail = false;
    }
    
    if (inMelee || hurt || coolDownTimer)
        weaponAvail = false;
    
    if (verify(opp))
    {
        if (opp.invincible || opp.hurt)
            weaponAvail = false;
    }
}
