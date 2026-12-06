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
    scrSfx(o42_Game.soundJumperMelee, 30);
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

var oldJetting = jetting;

if (fire2 && !disableSpecials && (!holdDown || o42_Game.VOLTANA_AIR_FLY))
{
    jetting = true;
    scrJPlat_Accelerate(id, 0, -JET_POWER, faceDirection, 1);
    
    if (deltaY < JET_MAX)
        deltaY = JET_MAX;
    
    AIR_MOVE_SPEED = AIR_MOVE_BOOST;
}
else
{
    jetting = false;
    
    if (AIR_MOVE_SPEED > AIR_MOVE_STANDARD)
        AIR_MOVE_SPEED -= 0.01;
}

if (jetting && !oldJetting)
{
}

var laserExists = false;

with (o42_Laser)
{
    if (fightID == other.fightID)
    {
        if (!deflected || !o42_Game.FASTER_WEAPONS)
            laserExists = true;
    }
}

with (o42__FX)
{
    if (fightID == other.fightID && !o42_Game.FASTER_WEAPONS)
        laserExists = true;
}

if (fire1 && !holdDown && !laserExists && !disableSpecials && !inBlock && !coolDownTimer)
{
    scrSfx(o42_Game.soundFlyerAttack, 40);
    coolDownTimer = 24;
    invincible = 0;
    var fx = scr42_FX(s42_ShotFxA, 1/3, x + (11 * faceDirection), y + 2);
    fx.depth = -110;
    var xShot = clamp(x + (15 * faceDirection), 40, 344);
    var yShotOff = 7;
    
    if (holdUp)
        yShotOff = -4;
    
    var laser = instance_create(xShot, y + yShotOff, o42_Laser);
    
    if (verify(laser))
    {
        scrJPlat_ObjectExitWall(laser, true);
        
        if (holdUp)
        {
            laser.deltaX = 3.5 * faceDirection;
            laser.deltaY = -3.5;
        }
        else
        {
            laser.deltaX = 3.5 * faceDirection;
            laser.deltaY = 3.5;
        }
        
        laser.fightID = fightID;
        laser.harm = laser.HARM_OTHER;
        
        if (o42_Game.alt[fightID])
            laser.sprite_index = s42_LaserAlt;
    }
}
