function scr07_PlayerHandleShot()
{
    if (firingDelay > 0)
    {
        firingDelay--;
        exit;
    }
    
    if (!fire1)
        exit;
    
    var tx = 0;
    var ty;
    
    if (flip)
        ty = 1;
    else
        ty = -1;
    
    var dir = 0;
    var dur = 20;
    
    if (holdUp || holdDown)
        lookCount = 0;
    
    var powerShot = o07__Game.modSlot[0] == 3;
    var triShot = o07__Game.modSlot[1] == 3;
    var phaseShot = o07__Game.modSlot[2] == 3;
    var longShot = o07__Game.modSlot[3] == 3;
    
    with (o07__Game)
    {
        if (powerShot)
            scrSfx(soundPlayerShotPower, 30);
        else
            scrSfx(soundPlayerShotNormal, 30);
    }
    
    var shotSpd = 6;
    
    if (modLoad[UnknownEnum.Value_2] >= o07__Game.modLimit)
    {
        o07__Game.hp = approach(o07__Game.hp, 1, 1);
        blink = 30;
        alarm[1] = 1;
        scrCreateBullet(oFX_ExplosionSmall, x, y, scrIRandom(360), -1, -1, 2);
    }
    
    trace("shoot!", modLoad);
    
    if (aimVert == -1 && !crouching)
    {
        dir = 90;
        ty = -16;
        
        if (vspd < 0)
        {
            shotSpd -= vspd;
            dur -= abs(vspd);
        }
    }
    else if (aimVert == 1 && !crouching)
    {
        dir = 270;
        ty = 16;
        
        if (vspd > 0)
        {
            shotSpd += vspd;
            dur -= abs(vspd);
        }
    }
    else
    {
        if (crouching)
            ty = ty * 8 * -1;
        else
            ty = ty * 8;
        
        if (hspd != 0)
        {
            shotSpd += abs(hspd);
            dur -= abs(hspd * 2);
        }
        
        tx = lerp(16, -16, faceLeft);
        dir = lerp(0, 180, faceLeft);
    }
    
    with (o07_pDrone)
    {
        if (isHacking == -4)
        {
            angle -= 0.03490658503988659;
            
            if (collision_line(x, y, other.x, other.y, obj_floor, true, false) == -4)
            {
                var droneshot = scrCreateBullet(o07_pShot, x, y, dir, 0, 0, shotSpd);
                droneshot.sprite_index = sFX_HitSmall;
                droneshot.damage = 5;
            }
        }
    }
    
    var obj = scrCreateBullet(o07_pShot, x + tx, y + ty, dir, 0, 0, shotSpd);
    obj.image_angle = 90;
    obj.alarm[0] = dur;
    
    if (powerShot)
    {
        obj.sprite_index = s07_pShotPower;
        obj.damage *= 2;
    }
    
    if (longShot)
        obj.alarm[0] = ceil(dur * 2.25);
    
    if (phaseShot)
        obj.phase = true;
    
    if (triShot)
    {
        trace(shotSpd);
        obj = scrCreateBullet(o07_pShot, x + tx, y + ty, dir + 330, 0, 0, shotSpd);
        
        if (powerShot)
        {
            obj.sprite_index = s07_pShotPower;
            obj.damage *= 2;
        }
        
        if (longShot)
            obj.alarm[0] = dur * 2;
        
        if (phaseShot)
            obj.phase = true;
        
        obj = scrCreateBullet(o07_pShot, x + tx, y + ty, dir + 30, 0, 0, shotSpd);
        
        if (powerShot)
        {
            obj.sprite_index = s07_pShotPower;
            obj.damage *= 2;
        }
        
        if (longShot)
            obj.alarm[0] = dur * 2;
        
        if (phaseShot)
            obj.phase = true;
    }
    
    with (o07_pShadow)
    {
        if (flip)
            ty = 1;
        else
            ty = -1;
        
        shotSpd = 6;
        ty = ty * 8;
        tx = lerp(16, -16, faceLeft);
        
        with (scrCreateBullet(o07_pShot, x + tx, y + ty, lerp(0, 180, faceLeft), 0, 0, shotSpd))
        {
            ignoreInvincible = true;
            damage = 5;
            
            if (powerShot)
            {
                sprite_index = s07_pShotPower;
                damage *= 2;
            }
            
            if (longShot)
                alarm[0] = 40;
            
            if (phaseShot)
                phase = true;
        }
    }
    
    firingDelay = firingDelayMax;
}

enum UnknownEnum
{
    Value_2 = 2
}
