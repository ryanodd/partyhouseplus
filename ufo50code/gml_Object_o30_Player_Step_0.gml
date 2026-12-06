if (!verify(o30_Game))
    exit;

event_inherited();

if (!fire1)
{
    if (moveDirection != 0)
        faceDirection = moveDirection;
}

if (faceDirection == RIGHT)
{
    fireX = 27;
    fireY = 14;
}

if (faceDirection == UP_RIGHT)
{
    fireX = 23;
    fireY = 6;
}

if (faceDirection == UP)
{
    fireX = 9;
    fireY = 6;
}

if (faceDirection == UP_LEFT)
{
    fireX = 3;
    fireY = 9;
}

if (faceDirection == LEFT)
{
    fireX = 3;
    fireY = 14;
}

if (faceDirection == DOWN_LEFT)
{
    fireX = 12;
    fireY = 18;
}

if (faceDirection == DOWN)
{
    fireX = 18;
    fireY = 22;
}

if (faceDirection == DOWN_RIGHT)
{
    fireX = 23;
    fireY = 18;
}

if (fire1)
{
    if (shootTimer == 0)
    {
        if (SHOOT_DAMAGE == 1)
            scrSfx(o30_Game.soundFireGunA, 30);
        else if (SHOOT_DAMAGE == 2)
            scrSfx(o30_Game.soundFireGunB, 30);
        else
            scrSfx(o30_Game.soundFireGunC, 30);
        
        shootTimer = SHOOT_TIMER_MAX;
        shotIndex++;
        var blast = instance_create(x + fireX, y + fireY, o30_ShotBlast);
        
        if (faceDirection == UP && verify(blast))
            blast.depth = depth + 1;
        
        if (SHOOT_SPREAD == 0)
        {
            var shot = instance_create(x + fireX, y + fireY, o30_BasicShot);
            
            if (verify(shot))
            {
                shot.damage = SHOOT_DAMAGE;
                shot.SHOOT_PUSH = SHOOT_PUSH;
                shot.SHOOT_BOUNCE = SHOOT_BOUNCE;
                shot.groupID = shotIndex;
                scrJTopDown_Accelerate(shot, faceDirection, BULLET_SPEED, 1, false);
            }
            
            if (CLONE)
            {
                with (o30_Hologram)
                {
                    blast = instance_create(x + fireX, y + fireY, o30_ShotBlast);
                    
                    if (faceDirection == UP && verify(blast))
                        blast.depth = depth + 1;
                    
                    shot = instance_create(x + fireX, y + fireY, o30_BasicShot);
                    
                    if (verify(shot))
                    {
                        shot.damage = other.SHOOT_DAMAGE;
                        shot.SHOOT_PUSH = other.SHOOT_PUSH;
                        shot.SHOOT_BOUNCE = other.SHOOT_BOUNCE;
                        shot.groupID = other.shotIndex;
                        scrJTopDown_Accelerate(shot, faceDirection, other.BULLET_SPEED, 1, false);
                    }
                }
            }
        }
        else if (SHOOT_SPREAD == 1)
        {
            shotAlternator = !shotAlternator;
            var shot = instance_create(x + fireX, y + fireY, o30_BasicShot);
            
            if (verify(shot))
            {
                shot.damage = lerp(1, SHOOT_DAMAGE, shotAlternator);
                shot.SHOOT_PUSH = lerp(false, SHOOT_PUSH, shotAlternator);
                shot.SHOOT_BOUNCE = lerp(false, SHOOT_BOUNCE, shotAlternator);
                shot.groupID = shotIndex;
                scrJTopDown_Accelerate(shot, faceDirection + 0.06, BULLET_SPEED, 1, false);
            }
            
            shot = instance_create(x + fireX, y + fireY, o30_BasicShot);
            
            if (verify(shot))
            {
                shot.damage = lerp(1, SHOOT_DAMAGE, !shotAlternator);
                shot.SHOOT_PUSH = lerp(false, SHOOT_PUSH, !shotAlternator);
                shot.SHOOT_BOUNCE = lerp(false, SHOOT_BOUNCE, !shotAlternator);
                shot.groupID = shotIndex;
                scrJTopDown_Accelerate(shot, faceDirection - 0.06, BULLET_SPEED, 1, false);
            }
            
            if (CLONE && verify(o30_Hologram))
            {
                shot = instance_create(o30_Hologram.x + fireX, o30_Hologram.y + fireY, o30_BasicShot);
                
                if (verify(shot))
                {
                    shot.damage = lerp(1, SHOOT_DAMAGE, shotAlternator);
                    shot.SHOOT_PUSH = lerp(false, SHOOT_PUSH, shotAlternator);
                    shot.SHOOT_BOUNCE = lerp(false, SHOOT_BOUNCE, shotAlternator);
                    scrJTopDown_Accelerate(shot, o30_Hologram.faceDirection + 0.06, BULLET_SPEED, 1, false);
                }
                
                shot = instance_create(o30_Hologram.x + fireX, o30_Hologram.y + fireY, o30_BasicShot);
                
                if (verify(shot))
                {
                    shot.damage = lerp(1, SHOOT_DAMAGE, !shotAlternator);
                    shot.SHOOT_PUSH = lerp(false, SHOOT_PUSH, !shotAlternator);
                    shot.SHOOT_BOUNCE = lerp(false, SHOOT_BOUNCE, !shotAlternator);
                    shot.groupID = shotIndex;
                    scrJTopDown_Accelerate(shot, o30_Hologram.faceDirection - 0.06, BULLET_SPEED, 1, false);
                }
            }
        }
        else if (SHOOT_SPREAD == 2)
        {
            var shot = instance_create(x + fireX, y + fireY, o30_BasicShot);
            
            if (verify(shot))
            {
                shot.damage = SHOOT_DAMAGE;
                shot.SHOOT_PUSH = SHOOT_PUSH;
                shot.SHOOT_BOUNCE = SHOOT_BOUNCE;
                shot.groupID = shotIndex;
                scrJTopDown_Accelerate(shot, faceDirection, BULLET_SPEED, 1, false);
            }
            
            shot = instance_create(x + fireX, y + fireY, o30_BasicShot);
            
            if (verify(shot))
            {
                shot.damage = 1;
                shot.SHOOT_PUSH = false;
                shot.SHOOT_BOUNCE = false;
                shot.groupID = shotIndex;
                scrJTopDown_Accelerate(shot, faceDirection + 0.12, BULLET_SPEED, 1, false);
            }
            
            shot = instance_create(x + fireX, y + fireY, o30_BasicShot);
            
            if (verify(shot))
            {
                shot.damage = 1;
                shot.SHOOT_PUSH = false;
                shot.SHOOT_BOUNCE = false;
                shot.groupID = shotIndex;
                scrJTopDown_Accelerate(shot, faceDirection - 0.12, BULLET_SPEED, 1, false);
            }
            
            if (CLONE && verify(o30_Hologram))
            {
                shot = instance_create(o30_Hologram.x + fireX, o30_Hologram.y + fireY, o30_BasicShot);
                
                if (verify(shot))
                {
                    shot.damage = SHOOT_DAMAGE;
                    shot.SHOOT_PUSH = SHOOT_PUSH;
                    shot.SHOOT_BOUNCE = SHOOT_BOUNCE;
                    shot.groupID = shotIndex;
                    scrJTopDown_Accelerate(shot, o30_Hologram.faceDirection, BULLET_SPEED, 1, false);
                }
                
                shot = instance_create(o30_Hologram.x + fireX, o30_Hologram.y + fireY, o30_BasicShot);
                
                if (verify(shot))
                {
                    shot.damage = 1;
                    shot.SHOOT_PUSH = false;
                    shot.SHOOT_BOUNCE = false;
                    shot.groupID = shotIndex;
                    scrJTopDown_Accelerate(shot, o30_Hologram.faceDirection + 0.12, BULLET_SPEED, 1, false);
                }
                
                shot = instance_create(o30_Hologram.x + fireX, o30_Hologram.y + fireY, o30_BasicShot);
                
                if (verify(shot))
                {
                    shot.damage = 1;
                    shot.SHOOT_PUSH = false;
                    shot.SHOOT_BOUNCE = false;
                    shot.groupID = shotIndex;
                    scrJTopDown_Accelerate(shot, o30_Hologram.faceDirection - 0.12, BULLET_SPEED, 1, false);
                }
            }
        }
    }
}

if (shootTimer > 0)
    shootTimer--;

if (fire2pressed && verify(o30_Landmine) && MINE_REMOTE)
{
    with (o30_Landmine)
        mineTimer = 9999;
}
else if (fire2pressed && !verify(o30_Landmine) && o30_Game.state == o30_Game.STATE_FIGHT)
{
    if (o30_Game.mines > 0)
    {
        scrSfx(o30_Game.soundPlaceMine, 56);
        o30_Game.mines--;
        var newMine = instance_create(x + 7, y + 20, o30_Landmine);
        
        if (verify(newMine))
        {
            newMine.MINE_SPRAY = MINE_SPRAY;
            newMine.MINE_REMOTE = MINE_REMOTE;
            newMine.MINE_LURE = MINE_LURE;
        }
        
        if (MINE_LURE)
        {
            with (o30__Enemy)
                lured = true;
        }
        
        if (CLONE && verify(o30_Hologram))
        {
            newMine = instance_create(o30_Hologram.x + 7, o30_Hologram.y + 20, o30_Landmine);
            
            if (verify(newMine))
            {
                newMine.MINE_SPRAY = MINE_SPRAY;
                newMine.MINE_REMOTE = MINE_REMOTE;
                newMine.MINE_LURE = MINE_LURE;
            }
            
            if (MINE_LURE)
            {
                with (o30__Enemy)
                    lured = true;
            }
        }
    }
    else
    {
        noMineTimer = 32;
        scrSfx(sfx_nope00, 57);
    }
}

if (dashInputTimer)
    dashInputTimer--;

if (DASH > 0 && !dashInputTimer && !dashTimer && !dashCoolDown && fire1pressed)
{
    dashInputTimer = 12;
}
else if (dashInputTimer && !dashTimer && !dashCoolDown && fire1pressed)
{
    scrSfx(o30_Game.soundDash, 35);
    dashDir = faceDirection;
    dashTimer = 16;
    hurtTimer = 24;
    dashCoolDown = 24;
    dashInputTimer = 0;
    dashDodged = false;
    
    if (CLONE && verify(o30_Hologram))
    {
        o30_Hologram.faceDirection = dashDir;
        o30_Hologram.dashDir = dashDir;
        o30_Hologram.dashTimer = dashTimer;
    }
}

if (dashTimer)
{
    dashTimer--;
    disableMovement = true;
    
    if (dashTimer == 0)
        disableMovement = false;
    
    scrJTopDown_Accelerate(id, dashDir, 3, true, 4);
}

if (dashCoolDown)
    dashCoolDown--;

if ((deltaX != 0 || deltaY != 0) && lavaWalkUses > 0)
{
    stepTimer++;
    
    if (stepTimer > 20)
    {
        stepTimer = 0;
        var footprint = scrFX(s30_Footprints, 0.1, x - (5 * deltaX), y - (5 * deltaY));
        
        with (footprint)
            depth = 505;
    }
}

if (verify(o30_BlastShield))
{
    o30_BlastShield.x = x;
    o30_BlastShield.y = y;
}

if (verify(o30_ProjectileShield))
{
    o30_ProjectileShield.x = x;
    o30_ProjectileShield.y = y;
}

if (hurtTimer)
    hurtTimer--;

var lava = instance_place(x, y, o30_Lava);

if (verify(lava) && !hurtTimer)
{
    if (!lava.filled)
    {
        if (lavaWalkUses <= 0)
        {
            o30_Game.hp -= LAVA_DAMAGE;
            hurtTimer = LAVA_HURT_FREQ;
            
            if (o30_Game.hp > 0)
                scrSfx(o30_Game.soundPlayerHurt, 68);
        }
        else
        {
            scrSfx(o30_Game.soundLavaDry, 55);
            lava.filled = true;
            lavaWalkUses--;
            scrFFrame(8);
        }
    }
}

var enemy = instance_place(x, y, o30__Enemy);

if (verify(enemy) && !hurtTimer)
{
    if (enemy.spawnTimer == 0)
    {
        o30_Game.hp -= enemy.damage;
        hurtTimer = 15;
        
        if (o30_Game.hp > 0)
            scrSfx(o30_Game.soundPlayerHurt, 68);
        
        scrFFrame(10);
    }
}

var dashThru = -4;

with (o30__Enemy)
{
    if (!hurtTimer && rectangle_in_rectangle(x + SHOT_MASK_LEFT, y + SHOT_MASK_TOP, x + SHOT_MASK_RIGHT, y + SHOT_MASK_BOT, other.x + other.SHOT_MASK_LEFT, other.y + other.SHOT_MASK_TOP, other.x + other.SHOT_MASK_RIGHT, other.y + other.SHOT_MASK_BOT))
        dashThru = id;
}

if (verify(dashThru) && dashTimer)
{
    scrFFrame(8);
    dashThru.hp -= 10;
    dashThru.hurtTimer = 8;
    dashDodged = true;
}

var projectile = collision_rectangle(x + SHOT_MASK_LEFT, y + SHOT_MASK_TOP, x + SHOT_MASK_RIGHT, y + SHOT_MASK_BOT, o30_EnemyProjectile, 0, 0);

if (verify(projectile) && !hurtTimer)
{
    if (deflectUses > 0)
    {
        scrSfx(o30_Game.soundDeflectShield, 69);
        var shield = instance_create(x, y, o30_ProjectileShield);
        
        with (shield)
            depth = other.depth - 1;
        
        deflectUses--;
        scrFFrame(8);
        var shot = instance_create(projectile.x, projectile.y, o30_BasicShot);
        
        if (verify(shot))
        {
            shot.damage = 3;
            shot.SHOOT_PUSH = 3.5;
            shot.deltaX = -projectile.deltaX;
            shot.deltaY = -projectile.deltaY;
        }
        
        with (projectile)
            instance_destroy();
    }
    else
    {
        o30_Game.hp -= projectile.damage;
        hurtTimer = 15;
        
        if (o30_Game.hp > 0)
            scrSfx(o30_Game.soundPlayerHurt, 68);
        
        scrFFrame(10);
        
        with (projectile)
            instance_destroy();
    }
}

if (verify(projectile) && dashTimer && !dashDodged)
{
    scrFFrame(8);
    dashDodged = true;
}

var EXPLOSION_GRACE = 2;
var explosion = collision_rectangle(x + SHOT_MASK_LEFT + EXPLOSION_GRACE, y + SHOT_MASK_TOP + EXPLOSION_GRACE, (x + SHOT_MASK_RIGHT) - EXPLOSION_GRACE, (y + SHOT_MASK_BOT) - EXPLOSION_GRACE, o30_ExplosionRound, 0, 0);

if (verify(explosion) && !hurtTimer && !ver(o30_BlastShield))
{
    if (shieldUses > 0)
    {
        var shield = instance_create(x, y, o30_BlastShield);
        
        with (shield)
            depth = other.depth - 1;
        
        shieldUses--;
        scrFFrame(8);
    }
    else
    {
        o30_Game.hp -= explosion.damage;
        hurtTimer = 20;
        scrFFrame(10);
    }
}

if (verify(explosion) && dashTimer && !dashDodged)
{
    scrFFrame(8);
    dashDodged = true;
}

var kit = instance_place(x, y, o30_Medkit);

if (verify(kit) && !dashTimer)
{
    if (kit.spawnTimer == 0)
    {
        scrSfx(o30_Game.soundCollectMedkit, 69);
        o30_Game.hp += MEDKIT_HP;
        o30_Game.hp = min(o30_Game.hp, o30_Game.HP_MAX);
        
        with (kit)
            instance_destroy();
    }
}
