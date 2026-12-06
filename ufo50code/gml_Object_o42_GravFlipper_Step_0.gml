scrInputClear();

if (!verify(o42_Game))
    exit;

if (disableAll)
    exit;

event_inherited();

if (!inMelee)
{
    meleeSfxTrig = false;
}
else if (!meleeSfxTrig)
{
    scrSfx(o42_Game.soundGravFlipperMelee, 30);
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

if (fire2pressed && !disableSpecials && !inBlock && !holdDown)
{
    yFlip *= -1;
    GRAVITY *= -1;
    deltaY *= 0.5;
    
    with (o42_Rocket)
    {
        if (fightID == other.fightID)
            GRAVITY *= -1;
    }
}

var rocketExists = false;

with (o42_Rocket)
{
    if (fightID == other.fightID)
    {
        if (!deflected || !o42_Game.FASTER_WEAPONS)
            rocketExists = true;
    }
}

with (o42_ExplosionBig)
{
    if (fightID == other.fightID && !o42_Game.FASTER_WEAPONS)
        rocketExists = true;
}

if (fire1 && !holdDown && !rocketExists && !disableSpecials && !inBlock && !coolDownTimer)
{
    if (!holdUp)
        scrSfx(o42_Game.soundGravFlipperAttackA, 40);
    else
        scrSfx(o42_Game.soundGravFlipperAttackB, 40);
    
    coolDownTimer = 24;
    invincible = 0;
    var fxDir = 90 - (faceDirection * 90);
    
    for (var i = -1; i < 2; i += 2)
    {
        var fx = scr42_FX(s42_ShotFxA, 0.2, x + (12 * faceDirection), y - 1);
        
        if (verify(fx))
        {
            fx.direction = fxDir - (60 * i);
            fx.speed = 2;
        }
    }
    
    var rocket = instance_create(x + (16 * faceDirection), y, o42_Rocket);
    
    if (verify(rocket))
    {
        rocket.deltaX = 4 * faceDirection;
        rocket.deltaY = -0.85 * gravDir;
        rocket.fightID = fightID;
        rocket.harm = rocket.HARM_OTHER;
        rocket.deflectPriority = 5.5;
        
        if (o42_Game.alt[fightID])
            rocket.sprite_index = s42_RocketAlt;
        
        if (GRAVITY < 0)
            rocket.GRAVITY *= -1;
        
        if (holdUp)
            rocket.armed = false;
    }
}
