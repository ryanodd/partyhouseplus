scrInputClear();

if (!verify(o42_Game))
    exit;

if (disableAll)
    exit;

if (inMelee)
    hovering = true;
else if (onGround)
    hovering = false;

if (hovering)
{
    gravityOn = false;
    jumping = false;
    deltaY = 0;
    offGround = 99;
    AIR_MOVE_SPEED = AIR_MOVE_SPEED_HOVER;
}
else
{
    gravityOn = true;
    AIR_MOVE_SPEED = AIR_MOVE_SPEED_STANDARD;
}

event_inherited();

if (!inMelee)
{
    meleeSfxTrig = false;
}
else if (!meleeSfxTrig)
{
    scrSfx(o42_Game.soundHovererMelee, 30);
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

if ((fire2pressed || hoverBuffer) && hovering && !inMelee)
{
    hovering = false;
    jumping = false;
    hoverBuffer = false;
}
else if (fire2pressed && hovering && inMelee)
{
    hoverBuffer = true;
}
else if (fire2pressed && !onGround && !disableSpecials && !hovering)
{
    scrSfx(o42_Game.soundHovererFly, 20);
    hovering = true;
    hoverBuffer = false;
}

var hammerExists = false;

with (o42_Hammer)
{
    if (fightID == other.fightID)
    {
        if (!deflected || !o42_Game.FASTER_WEAPONS)
            hammerExists = true;
    }
}

if (fire1 && !holdDown && !hammerExists && !disableSpecials && !inBlock && !coolDownTimer)
{
    if (!holdUp)
        scrSfx(o42_Game.soundHovererAttackA, 40);
    else
        scrSfx(o42_Game.soundHovererAttackB, 40);
    
    coolDownTimer = 24;
    invincible = 0;
    var hammer;
    
    if (!holdUp)
    {
        var fx = scr42_FX(s42_Slash3, 1/3, x + (faceDirection * 4), y - 12);
        
        if (verify(fx))
        {
            if (faceDirection == LEFT)
                fx.image_xscale = -1;
            
            fx.image_angle = 90 * faceDirection;
        }
        
        hammer = instance_create(x + (faceDirection * 6), y - 3, o42_Hammer);
    }
    else
    {
        var fx = scr42_FX(s42_Slash3, 1/3, x + (faceDirection * 12), y - 4);
        
        if (verify(fx))
        {
            fx.image_angle = 180 * faceDirection;
            
            if (faceDirection == RIGHT)
                fx.image_xscale = -1;
        }
        
        hammer = instance_create(x + (faceDirection * 3), y - 6, o42_Hammer);
    }
    
    if (verify(hammer))
    {
        scrJPlat_ObjectExitWall(hammer, true);
        hammer.deltaX = 3 * faceDirection;
        hammer.deltaY = -4;
        
        if (holdUp)
        {
            hammer.deltaX = 1 * faceDirection;
            hammer.deltaY = -6;
        }
        
        hammer.fightID = fightID;
        hammer.harm = hammer.HARM_OTHER;
        
        if (o42_Game.alt[fightID])
            hammer.sprite_index = s42_HammerAlt;
    }
}
