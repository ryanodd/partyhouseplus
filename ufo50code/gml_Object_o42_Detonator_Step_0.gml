scrInputClear();

if (!verify(o42_Game))
    exit;

if (disableAll)
    exit;

if (!coolDownTimer && extraCoolDownTimer)
    extraCoolDownTimer--;

event_inherited();

if ((coolDownTimer || extraCoolDownTimer) && !onGround && attackedInAir)
{
    gravityOn = false;
    deltaY = 0;
    deltaX = 0;
}
else
{
    gravityOn = true;
}

if (!inMelee)
{
    meleeSfxTrig = false;
}
else if (!meleeSfxTrig)
{
    scrSfx(o42_Game.soundDetonatorMelee, 30);
    meleeSfxTrig = true;
}

if (!meleeRecovery || !onGround)
{
    meleeRecoverySfxTrig = false;
}
else if (!meleeRecoverySfxTrig)
{
    scrSfx(o42_Game.soundMeleeRecovery, 30);
    meleeRecoverySfxTrig = true;
}

if (fire2pressed && !disableSpecials && !mineTimer && onGround && !inBlock)
{
    scrSfx(o42_Game.soundDetonatorMineSet, 20);
    mineTimer = MINE_COOLDOWN;
    var mine = instance_create(x, bboxBottom(), o42_LandMine);
    
    with (mine)
    {
        image_speed = 0.3;
        depth = other.depth - 1;
        explodeTimer = 0;
        fightID = other.fightID;
        armed = false;
        
        if (o42_Game.alt[fightID])
            mine.sprite_index = s42_LandMineAlt;
    }
}

if (mineTimer)
{
    mineTimer--;
    
    if (mineTimer == 0)
    {
        with (o42_LandMine)
        {
            if (fightID == other.fightID)
                armed = true;
        }
    }
}

var shotExists = false;

with (o42_Nail)
{
    if (fightID == other.fightID)
    {
        if (!deflected || !o42_Game.FASTER_WEAPONS)
            shotExists = true;
    }
}

with (o42__FX)
{
    if (fightID == other.fightID)
        shotExists = true;
}

if (fire1 && !holdDown && !shotExists && !disableSpecials && !inBlock && !coolDownTimer && !extraCoolDownTimer)
{
    scrSfx(o42_Game.soundDetonatorAttack, 40);
    
    if (onGround)
        attackedInAir = false;
    else
        attackedInAir = true;
    
    coolDownTimer = 24;
    extraCoolDownTimer = 0;
    invincible = 0;
    
    if (!holdUp)
    {
        var fx = scr42_FX(s42_Slash3, 1/3, x + (16 * faceDirection), y);
        
        if (verify(fx))
        {
            if (faceDirection == LEFT)
                fx.image_xscale = -1;
        }
        
        var shotDir = 90 - (faceDirection * 90);
        
        for (var i = 0; i < 3; i++)
        {
            var shotDirMod = shotDir + (20 * (i - 1));
            var xShot = x + lengthdir_x(8, shotDirMod);
            var yShot = y + lengthdir_y(8, shotDirMod);
            var shot = instance_create(xShot, yShot, o42_Nail);
            
            if (verify(shot))
            {
                scrJPlat_ObjectExitWall(shot, true);
                shot.deltaX = lengthdir_x(4, shotDirMod);
                shot.deltaY = lengthdir_y(4, shotDirMod);
                shot.fightID = fightID;
                shot.harm = shot.HARM_OTHER;
                shot.timer = 2;
                
                if (o42_Game.alt[fightID])
                    shot.sprite_index = s42_NailAlt;
            }
        }
    }
    else
    {
        var fx = scr42_FX(s42_Slash3, 1/3, x, y - 12);
        
        if (verify(fx))
        {
            if (faceDirection == LEFT)
                fx.image_xscale = -1;
            
            fx.image_angle = 90 * faceDirection;
        }
        
        var shotDir = 90;
        
        for (var i = 0; i < 3; i++)
        {
            var shotDirMod = shotDir + (20 * (i - 1));
            var xShot = x + lengthdir_x(8, shotDirMod);
            var yShot = y + lengthdir_y(8, shotDirMod);
            var shot = instance_create(xShot, yShot, o42_Nail);
            
            if (verify(shot))
            {
                scrJPlat_ObjectExitWall(shot, true);
                shot.deltaX = lengthdir_x(4, shotDirMod);
                shot.deltaY = lengthdir_y(4, shotDirMod);
                shot.fightID = fightID;
                shot.harm = shot.HARM_OTHER;
                shot.imageAngle = 90;
                shot.timer = 2;
                
                if (o42_Game.alt[fightID])
                    shot.sprite_index = s42_NailAlt;
            }
        }
    }
}
else if (fire1 && holdDown && !shotExists && !disableSpecials && !coolDownTimer && !extraCoolDownTimer)
{
    scrSfx(o42_Game.soundDetonatorAttack, 40);
    
    if (onGround)
        attackedInAir = false;
    else
        attackedInAir = true;
    
    coolDownTimer = 24;
    extraCoolDownTimer = 0;
    invincible = 0;
    var fx = scr42_FX(s42_Slash3, 1/3, x, y + 12);
    
    if (verify(fx))
    {
        if (faceDirection == LEFT)
            fx.image_xscale = -1;
        
        fx.image_yscale = -1;
        fx.image_angle = 270 * faceDirection;
    }
    
    var shotDir = 270;
    
    for (var i = 0; i < 3; i++)
    {
        var shotDirMod = shotDir + (20 * (i - 1));
        var xShot = x + lengthdir_x(8, shotDirMod);
        var yShot = y + lengthdir_y(8, shotDirMod);
        var shot = instance_create(xShot, yShot, o42_Nail);
        
        if (verify(shot))
        {
            scrJPlat_ObjectExitWall(shot, true);
            shot.deltaX = lengthdir_x(4, shotDirMod);
            shot.deltaY = lengthdir_y(4, shotDirMod);
            shot.fightID = fightID;
            shot.harm = shot.HARM_OTHER;
            shot.imageAngle = 90;
            shot.timer = 2;
            
            if (o42_Game.alt[fightID])
                shot.sprite_index = s42_NailAlt;
        }
    }
}
