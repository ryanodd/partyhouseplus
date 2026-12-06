function scr49_ClaimPowerUp(arg0)
{
    var puID = arg0;
    
    if (verify(puID) && !crashTimer)
    {
        if (!puID.playerTimer[myColor])
        {
            with (o49_Game)
                scrSfx(soundPowerUpClaim, 70);
            
            scrFFrame(12);
            puID.player = myColor;
            puID.triggerTimer = POWER_UP_COOLDOWN;
            puID.playerTimer[myColor] = POWER_UP_COOLDOWN;
            
            for (var i = 0; i < 360; i += 45)
            {
                var fx = scrFX(sFX_StarRotate, 0.2, puID.x, puID.y);
                
                with (fx)
                {
                    direction = i;
                    speed = 0.5;
                }
            }
            
            if (puID.image_index == DRONE)
            {
                var droneCount = 0;
                
                with (o49_Helicopter)
                {
                    if (myColor == other.myColor)
                        droneCount++;
                }
                
                if (droneCount < 3)
                {
                    var obj = instance_create(prevX, prevY, o49_Helicopter);
                    
                    if (verify(obj))
                    {
                        obj.faceDirection = faceDirection;
                        obj.defaultDirection = faceDirection;
                        
                        if ((floor(o49_Game.matchTimer / 8) % 2) == 0)
                            obj.defaultRotation = 1;
                        else
                            obj.defaultRotation = -1;
                        
                        obj.myColor = myColor;
                    }
                }
                
                if (droneCount >= 1)
                {
                    with (o49_Helicopter)
                    {
                        if (myColor == other.myColor)
                        {
                            if (o49_Game.numPlayers == 1)
                                invincibleTimer = STARTING_INVINCIBLE_TIME;
                            
                            dashTimer = STARTING_INVINCIBLE_TIME;
                            puID.multi = true;
                        }
                    }
                }
            }
            
            if (puID.image_index == FIRE)
            {
                fireAmmo = AMMO_AMOUNT;
                
                if (fireOn)
                {
                    puID.multi = true;
                    fireAmmo = ceil(1.5 * AMMO_AMOUNT);
                }
                
                fireOn++;
            }
            
            if (puID.image_index == NAILS)
            {
                nailAmmo = SPIKE_AMMO_AMOUNT;
                
                if (nailOn)
                {
                    puID.multi = true;
                    nailAmmo = ceil(SPIKE_AMMO_AMOUNT * 1.5);
                }
                
                nailOn++;
            }
            
            if (puID.image_index == INVINCIBLE)
            {
                if (turboMode)
                    puID.multi = true;
                
                invincibleTimer = INVINCIBLE_PU_AMOUNT;
                dashTimer = INVINCIBLE_PU_AMOUNT;
                dashLevel++;
                turboMode = INVINCIBLE_PU_AMOUNT;
                
                if (puID.multi)
                {
                    invincibleTimer += round(INVINCIBLE_PU_AMOUNT / 2);
                    dashTimer += round(INVINCIBLE_PU_AMOUNT / 2);
                    turboMode += round(INVINCIBLE_PU_AMOUNT / 2);
                }
            }
            
            if (puID.image_index == CLOCK)
            {
                muteBGM();
                
                with (o49_Game)
                {
                    clockStopped = other.CLOCK_STOP_AMOUNT;
                    
                    with (o49__Enemy)
                        stopMovement = true;
                }
            }
        }
    }
}
