if (hoverTimer == 0)
    scr43_Sfx(o43_Game.soundSpecialInit, 70, 70, 70);

hoverTimer++;

if (SPECIAL_ACTION == SA_VORTEX || SPECIAL_ACTION == SA_VORTEX_PLUS)
{
    if (hoverTimer == 1)
    {
        if (hasBeanbag > 0)
            hasBeanbag--;
        
        if (team == 1)
            vortex = instance_create(x + 12, y - jumpDelta, o43_Vortex);
        
        if (team == 2)
            vortex = instance_create(x - 12, y - jumpDelta, o43_Vortex);
        
        if (verify(vortex))
        {
            if (SPECIAL_ACTION == SA_VORTEX_PLUS)
                vortex.sprite_index = s43_VortexPlus;
        }
        
        vortexedBag = -4;
    }
    
    if (hoverTimer >= 15 && !verify(vortexedBag) && !scr43_HandsFull(id))
    {
        var longestDistance = 0;
        var farthestBag = -4;
        
        with (o43_BeanbagSliding)
        {
            var dist = point_distance(other.x, other.y - other.jumpDelta, x, y);
            var bbSpeed = point_distance(0, 0, deltaX, deltaY);
            
            if (dist > longestDistance && (team != other.team || bbSpeed < 1))
            {
                longestDistance = dist;
                farthestBag = id;
            }
        }
        
        with (o43_Beanbag)
        {
            if (other.team == 1 && x >= other.RIGHT_BOUNDARY)
            {
                var dist = point_distance(other.x, other.y - other.jumpDelta, x, y);
                
                if (dist > longestDistance)
                {
                    longestDistance = dist;
                    farthestBag = id;
                }
            }
            
            if (other.team == 2 && x <= other.LEFT_BOUNDARY)
            {
                var dist = point_distance(other.x, other.y - other.jumpDelta, x, y);
                
                if (dist > longestDistance)
                {
                    longestDistance = dist;
                    farthestBag = id;
                }
            }
        }
        
        with (o43_BeanbagPassed)
        {
            var dist = point_distance(other.x, other.y - other.jumpDelta, x, y);
            
            if (dist > longestDistance && !isVortexed)
            {
                longestDistance = dist;
                farthestBag = id;
            }
        }
        
        with (o43_SpecialFlaming)
        {
            var dist = point_distance(other.x, other.y - other.jumpDelta, x, y);
            
            if (dist > longestDistance && team != other.team)
            {
                longestDistance = dist;
                farthestBag = id;
            }
        }
        
        with (o43_SpecialBoomerang)
        {
            var dist = point_distance(other.x, other.y - other.jumpDelta, x, y);
            
            if (dist > longestDistance && team != other.team)
            {
                longestDistance = dist;
                farthestBag = id;
            }
        }
        
        with (o43_SpecialBomb)
        {
            var dist = point_distance(other.x, other.y - other.jumpDelta, x, y);
            
            if (dist > longestDistance && team != other.team)
            {
                longestDistance = dist;
                farthestBag = id;
            }
        }
        
        if (verify(farthestBag))
        {
            event_user(6);
            scr43_Sfx(o43_Game.soundSpecialActionVortex, 71, 71, 71);
            vortexedBag = instance_create(farthestBag.x, farthestBag.y, o43_BeanbagPassed);
            vortexedBag.target = id;
            vortexedBag.passer = teammate;
            vortexedBag.speed = 0.2;
            vortexedBag.isVortexed = true;
            
            with (farthestBag)
                instance_destroy();
        }
    }
    
    if (hoverTimer >= 15)
    {
        with (vortexedBag)
        {
            if (speed <= 15)
                speed += 0.15;
        }
    }
    
    if (scr43_HandsFull(id) || (hoverTimer >= 100 && !verify(vortexedBag)))
    {
        event_user(6);
        hovering = false;
        special -= SPECIAL_COST;
        
        with (vortex)
            instance_destroy();
        
        vortex = -4;
        
        with (o43_BeanbagPassed)
        {
            if (isVortexed)
            {
                instance_create(x, y, o43_Beanbag);
                instance_destroy();
            }
        }
    }
}

if (SPECIAL_ACTION == SA_QUAKE)
{
    if (hoverTimer == 1)
    {
        if (team == 1)
            quake = instance_create(x + 12, y - jumpDelta, o43_Quake);
        
        if (team == 2)
            quake = instance_create(x - 12, y - jumpDelta, o43_Quake);
        
        impact = -4;
    }
    
    if (hoverTimer >= 30)
    {
        if (verify(quake))
        {
            quake.y++;
            
            if (quake.y >= (y + 12))
            {
                event_user(6);
                scr43_Sfx(o43_Game.soundSpecialActionQuake, 79, 79, 79);
                impact = scrFX(s43_SpecialExplosion, 1/3, quake.x, quake.y);
                
                if (is_array(opponents))
                {
                    for (var i = 0; i < numOpponents; i++)
                    {
                        with (opponents[i])
                        {
                            if (jumpDelta == 0 && !knockDownTimer)
                            {
                                event_user(5);
                                knockDownTimer = round(KNOCKDOWN_TIME * 1.5);
                                tSlipFx = 5;
                                
                                with (o43_BananaPeel)
                                    puddleTimer = 100;
                            }
                        }
                    }
                }
                
                with (quake)
                    instance_destroy();
                
                quake = -4;
            }
        }
        else if (verify(impact))
        {
            set_yview(scrChoose(1, 2, 3) * scrChoose(-1, 1));
        }
        else
        {
            set_view(0, 0);
            impact = -4;
            hovering = false;
            special -= SPECIAL_COST;
        }
    }
}

if (SPECIAL_ACTION == SA_BALLOON)
{
    if (hoverTimer == 1)
    {
        if (team == 1)
            icon = instance_create(x + 12, y - jumpDelta, o43_WaterBalloonIcon);
        
        if (team == 2)
            icon = instance_create(x - 12, y - jumpDelta, o43_WaterBalloonIcon);
    }
    
    if (hoverTimer >= 40)
    {
        event_user(6);
        scr43_Sfx(o43_Game.soundSpecialThrow, 45, 45, 45);
        
        with (icon)
            instance_destroy();
        
        icon = -4;
        var balloon = instance_create(x + 12, y + 12, o43_WaterBalloon);
        
        if (verify(balloon))
        {
            if (team == 1)
                balloon.deltaX = 4;
            
            if (team == 2)
                balloon.deltaX = -4;
            
            balloon.inAir = true;
            balloon.zHeight = 20;
            balloon.deltaZ = 4.5;
            balloon.thrower = id;
            balloon.team = team;
            hovering = false;
            special -= SPECIAL_COST;
        }
    }
}

if (SPECIAL_ACTION == SA_REPEL)
{
    if (hoverTimer == 1)
    {
        event_user(6);
        scr43_Sfx(o43_Game.soundSpecialActionRepel, 78, 78, 78);
        
        if (team == 1)
            repel = instance_create(x + 12, y - jumpDelta, o43_Repel);
        
        if (team == 2)
            repel = instance_create(x - 12, y - jumpDelta, o43_Repel);
        
        if (verify(repel))
        {
            repel.hoverTimer = hoverTimer;
            
            if (team == 2)
                repel.image_xscale = -1;
        }
    }
    
    if (hoverTimer >= 20)
    {
        var force;
        
        if (team == 1)
            force = 0.4;
        
        if (team == 2)
            force = -0.4;
        
        with (o43_Beanbag)
        {
            instance_create(x, y, o43_BeanbagSliding);
            instance_destroy();
        }
        
        with (o43_BeanbagSliding)
        {
            if (team != other.team)
                thrower = -4;
            
            deltaX += force;
            
            if (deltaX > 15)
                deltaX = 15;
            
            if (deltaX < -15)
                deltaX = -15;
        }
        
        with (o43_WaterBalloon)
        {
            thrower = -4;
            deltaX += force;
            
            if (deltaX > 15)
                deltaX = 15;
            
            if (deltaX < -15)
                deltaX = -15;
        }
        
        with (o43_SpecialFlaming)
        {
            thrower = -4;
            deltaX += force;
            
            if (deltaX > 15)
                deltaX = 15;
            
            if (deltaX < -15)
                deltaX = -15;
        }
        
        with (o43_SpecialBomb)
        {
            thrower = -4;
            deltaX += force;
            
            if (deltaX > 15)
                deltaX = 15;
            
            if (deltaX < -15)
                deltaX = -15;
        }
        
        with (o43_SpecialWave)
        {
            team = other.team;
            thrower = other.teammate.id;
            creator = other.id;
        }
        
        with (o43_SpecialBoomerang)
        {
            thrower = -4;
            deltaX += force;
            
            if (deltaX > 15)
                deltaX = 15;
            
            if (deltaX < -15)
                deltaX = -15;
        }
        
        with (o43_SpecialBanana)
        {
            thrower = -4;
            deltaX += force;
            
            if (deltaX > 15)
                deltaX = 15;
            
            if (deltaX < -15)
                deltaX = -15;
        }
        
        with (o43_Gatorade)
        {
            deltaX += force;
            
            if (deltaX > 15)
                deltaX = 15;
            
            if (deltaX < -15)
                deltaX = -15;
            
            spinning = true;
        }
        
        with (o43_BananaPeel)
        {
            deltaX += force;
            
            if (deltaX > 15)
                deltaX = 15;
            
            if (deltaX < -15)
                deltaX = -15;
        }
    }
    
    if (hoverTimer >= 130)
    {
        with (repel)
            instance_destroy();
        
        repel = -4;
        hovering = false;
        special -= SPECIAL_COST;
    }
}

if (SPECIAL_ACTION == SA_MAGNET)
{
    if (hoverTimer == 1)
    {
        if (team == 1)
            magnet = instance_create(x + 12, y - jumpDelta, o43_Magnet);
        
        if (team == 2)
            magnet = instance_create(x - 12, y - jumpDelta, o43_Magnet);
        
        if (verify(magnet))
        {
            if (team == 2)
                magnet.image_xscale = -1;
        }
    }
    
    if (hoverTimer == 20)
    {
        var xPos;
        
        if (team == 1)
            xPos = 336;
        else
            xPos = 32;
        
        for (var i = 64; i <= 176; i += 16)
        {
            var gear = instance_create(xPos, i, o43_SpecialGear);
            
            with (gear)
            {
                if (other.team == 1)
                    gear.moveDir = LEFT;
                else
                    gear.moveDir = RIGHT;
                
                delayTimer = 64;
            }
        }
    }
    
    if (hoverTimer == 85)
    {
        event_user(6);
        scrSfx(o43_Game.soundSpecialActionMagnet, 76);
    }
    
    if (hoverTimer >= 130)
    {
        with (magnet)
            instance_destroy();
        
        magnet = -4;
        hovering = false;
        special -= SPECIAL_COST;
    }
}
