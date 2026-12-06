if (disableAll)
    exit;

event_inherited();

if (!disableInteraction)
{
    var weapon = instance_place(x, y, o42__Weapon);
    
    if (verify(weapon) && weapon != tempSafeWeapon)
    {
        if ((weapon.harm == weapon.HARM_OTHER && weapon.fightID != fightID) || (weapon.harm == weapon.HARM_SELF && weapon.fightID == fightID) || weapon.harm == weapon.HARM_ALL)
        {
            if (!invincible && !hurt && !inMelee && !specialMelee)
            {
                scr42_HurtPlayer(id, weapon.x, weapon.y, weapon.damage);
                
                with (weapon)
                    instance_destroy();
            }
            else if ((inMelee || specialMelee) && !dodged)
            {
                dodged = true;
                tempSafeWeapon = weapon;
                tempSafeExplosionFightID = weapon.fightID;
                var msgX = scrQuantize(x, 8);
                var msgY = scrQuantize(y, 8) - 24;
                var msg = scr42_Message(scrStringExt("dodge", 0, 8, 0), msgY, 16, global.fontDefault, -1);
                
                with (msg)
                {
                    xPos = msgX - 32;
                    width = 65;
                }
                
                if (o42_Game.HIT_PAUSE)
                    scr42_FreezeFrame(6);
            }
        }
    }
    
    var otherPlayer = collision_rectangle(bbox_left - 4, bbox_top, bbox_right + 4, bbox_bottom, o42__Player, 0, 1);
    
    if (verify(otherPlayer))
    {
        if ((inMelee || specialMelee) && !invincible && !hurt && !inBlock && (otherPlayer.inMelee || otherPlayer.specialMelee) && !otherPlayer.invincible && !otherPlayer.hurt && !otherPlayer.inBlock)
        {
            depth = -10;
            otherPlayer.depth = -10;
            var myPriority;
            
            if (inMelee)
                myPriority = meleePriority;
            else
                myPriority = specialMeleePriority;
            
            var theirPriority;
            
            if (otherPlayer.inMelee)
                theirPriority = otherPlayer.meleePriority;
            else
                theirPriority = otherPlayer.specialMeleePriority;
            
            if (myPriority == theirPriority)
            {
                if (inMelee)
                {
                    holdFrame = FRAME_MELEE;
                    holdAngle = spriteAngle;
                }
                else if (specialMelee)
                {
                    holdFrame = image_index;
                    holdAngle = spriteAngle;
                    specialMeleeBlocked = true;
                }
                
                with (otherPlayer)
                {
                    if (inMelee)
                    {
                        holdFrame = FRAME_MELEE;
                        holdAngle = spriteAngle;
                    }
                    else if (specialMelee)
                    {
                        holdFrame = image_index;
                        holdAngle = spriteAngle;
                        specialMeleeBlocked = true;
                    }
                }
                
                scrJPlat_ObjectExitWall(id, false);
            }
            
            if (myPriority <= theirPriority)
                scr42_HurtPlayer(id, round((x + otherPlayer.x) / 2), round((y + otherPlayer.y) / 2), otherPlayer.damage);
            
            if (myPriority >= theirPriority)
                scr42_HurtPlayer(otherPlayer, round((x + otherPlayer.x) / 2), round((y + otherPlayer.y) / 2), damage);
            
            if (o42_Game.HIT_PAUSE)
                scr42_FreezeFrame(16);
        }
        else if ((otherPlayer.inMelee || otherPlayer.specialMelee) && !invincible && !hurt && !inBlock)
        {
            otherPlayer.depth = -10;
            scr42_HurtPlayer(id, round((x + otherPlayer.x) / 2), round((y + otherPlayer.y) / 2), otherPlayer.damage);
            otherPlayer.meleeHit = true;
        }
        else if ((otherPlayer.inMelee || otherPlayer.specialMelee) && inBlock)
        {
            scrSfx(o42_Game.soundBlock, 60);
            
            with (otherPlayer)
            {
                dodged = false;
                meleeHit = false;
                
                if (inMelee)
                {
                    deltaX *= -1;
                    inMelee = false;
                    meleeRecovery = (MELEE_COOLDOWN * 2) + 16;
                    wasBlocked = true;
                    scrJPlat_ObjectExitWall(id, false);
                    holdFrame = FRAME_MELEE;
                    holdAngle = spriteAngle;
                }
                else if (specialMelee)
                {
                    deltaX *= -1;
                    deltaY = 0;
                    scr42_RestoreNormal();
                    specialMelee = false;
                    specialMeleeBlocked = true;
                    meleeRecovery = (MELEE_COOLDOWN * 2) + 16;
                    wasBlocked = true;
                    scrJPlat_ObjectExitWall(id, false);
                    holdFrame = image_index;
                    holdAngle = spriteAngle;
                }
            }
            
            invincible = 0;
            scr42_FX(s42_Block2, 0.5, round((x + otherPlayer.x) / 2), round((y + otherPlayer.y) / 2));
            var msgX = scrQuantize(round((x + otherPlayer.x) / 2), 8);
            var msgY = scrQuantize(round((y + otherPlayer.y) / 2), 8) - 24;
            var msg = scr42_Message(scrStringExt("blocked", 0, 8, 0), msgY, 48, global.fontDefault, -1);
            
            with (msg)
            {
                xPos = msgX - 32;
                width = 65;
            }
            
            if (o42_Game.HIT_PAUSE)
                scr42_FreezeFrame(48);
        }
    }
    
    var explosion = instance_place(x, y, o42_ExplosionBig);
    
    if (verify(explosion) && !invincible && !hurt && !inMelee && !specialMelee)
    {
        if (explosion.fightID != tempSafeExplosionFightID)
            scr42_HurtPlayer(id, round((x + explosion.x) / 2), round((y + explosion.y) / 2), 1);
    }
    
    var mine = collision_rectangle(bbox_left, bbox_bottom - 4, bbox_right, bbox_bottom, o42_LandMine, 0, 0);
    
    if (verify(mine))
    {
        var _mineImmunity = false;
        
        if (MINE_IMMUNITY && mine.fightID == fightID)
            _mineImmunity = true;
        
        if (mine.armed && onGround && !_mineImmunity && !inMelee && !specialMelee && !invincible && !hurt)
        {
            scrSfx(o42_Game.soundExplosionMine[scrChoose(0, 1, 2)], 50);
            scr42_FX(s42_ExplosionVert, 1/3, mine.x, mine.y - 7);
            scr42_HurtPlayer(id, mine.x, mine.y, 1);
            
            with (mine)
                instance_destroy();
        }
        else if (mine.armed && onGround && !inMelee && _mineImmunity && !hurt)
        {
            scrSfx(o42_Game.soundExplosionMine[scrChoose(0, 1, 2)], 50);
            scr42_FX(s42_ExplosionVert, 1/3, mine.x, mine.y - 7);
            deltaY = 0;
            stopY = false;
            scrJPlat_Accelerate(id, 0, -JUMP_STRENGTH, faceDirection, 1);
            
            with (mine)
                instance_destroy();
        }
        else if (mine.armed && onGround && inMelee && _mineImmunity && !hurt)
        {
            scrSfx(o42_Game.soundExplosionMine[scrChoose(0, 1, 2)], 50);
            scr42_FX(s42_ExplosionVert, 1/3, mine.x, mine.y - 7);
            deltaY = 0;
            stopY = false;
            scrJPlat_Accelerate(id, MELEE_SPEED, -JUMP_STRENGTH * 0.6, faceDirection, 0);
            
            with (mine)
                instance_destroy();
        }
        else if (!_mineImmunity && (inMelee || specialMelee))
        {
            scrSfx(o42_Game.soundExplosionMine[scrChoose(0, 1, 2)], 50);
            scr42_FX(s42_ExplosionVert, 1/3, mine.x, mine.y - 7);
            
            with (mine)
                instance_destroy();
        }
        else if (!_mineImmunity && invincible)
        {
            scrSfx(o42_Game.soundExplosionMine[scrChoose(0, 1, 2)], 50);
            scr42_FX(s42_ExplosionVert, 1/3, mine.x, mine.y - 7);
            
            with (mine)
                instance_destroy();
        }
    }
    
    var ring = instance_place(x, y, o42_Ring);
    
    if (inElevator)
        ring = collision_rectangle(bbox_left - 8, bbox_top, bbox_right + 8, bbox_bottom, o42_Ring, false, true);
    
    if (verify(ring) && !hurt && ring.timer >= 24)
    {
        if (ring.state == ring.STATE_BURN && !invincible)
        {
            scr42_HurtPlayer(id, round((x + ring.x) / 2), round((y + ring.y) / 2), 1);
        }
        else if (ring.state == ring.STATE_READY && (!meleeHit || !ring.gravityOn))
        {
            scrSfx(o42_Game.soundCollectRing[min(rings, 2)], 65 + rings);
            var angleDelta;
            
            if (rings == 0)
                angleDelta = 120;
            else if (rings == 1)
                angleDelta = 60;
            else if (rings == 2)
                angleDelta = 40;
            else if (rings == 3)
                angleDelta = 30;
            else if (rings == 4)
                angleDelta = 24;
            else
                angleDelta = 20;
            
            for (var i = 0; i < 360; i += angleDelta)
            {
                var fx = scr42_FX(s42_StarRotate, 0.2, ring.x, ring.y);
                
                with (fx)
                {
                    direction = i;
                    speed = 0.7;
                }
            }
            
            if (o42_Game.NUM_FIGHTERS == 3 && fightID == 2)
            {
                with (o42_Game.fighter[1])
                {
                    rings++;
                    justGotRing = 48;
                }
            }
            else
            {
                rings++;
                justGotRing = 48;
            }
            
            with (ring)
                instance_destroy();
            
            if (rings >= o42_Game.ringsRequired)
                scr42_FreezeFrame(64);
        }
    }
    
    ring = instance_place(grappleX, grappleY, o42_Ring);
    
    if (verify(ring) && grappleState && !hurt && !meleeHit && !coolDownTimer)
    {
        if (ring.state == ring.STATE_BURN && !invincible)
        {
            with (ring)
            {
                var ringXDir;
                
                if (ring.x < other.grappleX)
                    ringXDir = -1;
                else
                    ringXDir = 1;
                
                deltaX = ringXDir * rand(2, 5);
                ringXDir *= -1;
                deltaY = rand(-2, -5);
                gravityOn = true;
                ignoreFloor = false;
                ignoreWalls = false;
                scrJPlat_ObjectExitWall(id, 1);
            }
            
            scr42_HurtPlayer(id, round((grappleX + ring.x) / 2), round((grappleY + ring.y) / 2), 1);
        }
        else if (ring.state == ring.STATE_READY)
        {
            scrSfx(o42_Game.soundCollectRing[min(rings, 2)], 65);
            var angleDelta;
            
            if (rings == 0)
                angleDelta = 120;
            else if (rings == 1)
                angleDelta = 60;
            else if (rings == 2)
                angleDelta = 40;
            else if (rings == 3)
                angleDelta = 30;
            else if (rings == 4)
                angleDelta = 24;
            else
                angleDelta = 20;
            
            for (var i = 0; i < 360; i += angleDelta)
            {
                var fx = scr42_FX(s42_StarRotate, 0.2, ring.x, ring.y);
                
                with (fx)
                {
                    direction = i;
                    speed = 0.7;
                }
            }
            
            if (o42_Game.NUM_FIGHTERS == 3 && fightID == 2)
            {
                with (o42_Game.fighter[1])
                {
                    rings++;
                    justGotRing = 48;
                }
            }
            else
            {
                rings++;
                justGotRing = 48;
            }
            
            with (ring)
                instance_destroy();
            
            if (rings >= o42_Game.ringsRequired)
                scr42_FreezeFrame(64);
        }
    }
}

if (verify(slash))
{
    slash.x = x;
    slash.y = y;
}

for (var i = 7; i >= 1; i--)
{
    oldFrame[i + 1] = oldFrame[i];
    oldAngle[i + 1] = oldAngle[i];
}

oldFrame[1] = image_index;
oldAngle[1] = spriteAngle;
event_user(0);

with (o42__Player)
{
    if (holdFrame >= 0)
    {
        image_index = holdFrame;
        spriteAngle = holdAngle;
        holdFrame = -1;
    }
}
