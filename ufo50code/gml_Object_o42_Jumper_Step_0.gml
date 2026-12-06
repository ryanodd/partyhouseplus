scrInputClear();

if (!verify(o42_Game))
    exit;

if (disableAll)
    exit;

event_inherited();

if (jumpDownTimer)
    alreadyDoubleJumped = true;

if (!jumpDownTimer && holdDown)
    ALLOW_DOUBLE_JUMP = false;
else
    ALLOW_DOUBLE_JUMP = true;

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

if (!alreadyDoubleJumped)
{
    doubleJumpSfxTrig = false;
}
else if (!doubleJumpSfxTrig)
{
    scrSfx(o42_Game.soundJumperDoubleJump, 20);
    doubleJumpSfxTrig = true;
}

if (alreadyDoubleJumped && (!holdDown || jumpDownTimer))
    deflecting = true;
else
    deflecting = false;

var dagger = collision_rectangle(bbox_left, bbox_top + 6, bbox_right, bbox_bottom - 6, o42_Dagger, 0, 1);

if (verify(dagger))
{
    if (deflecting && !dagger.deflected && dagger.image_index == 0)
    {
        if ((dagger.bounced && dagger.fightID == fightID) || dagger.fightID != fightID)
        {
            scrSfx(o42_Game.soundJumperDeflectDagger, 40);
            scr42_FX(s42_Deflect, 0.5, round((x + dagger.x) / 2), round((y + dagger.y) / 2));
            var opponent = o42_Game.fighter[!fightID];
            
            if (verify(opponent))
            {
                if (opponent.x < x)
                    dagger.deltaX = -6;
                else
                    dagger.deltaX = 6;
                
                if (opponent.y < y)
                {
                    dagger.deltaY = -6;
                }
                else
                {
                    dagger.deltaY = 6;
                    dagger.yFlip = -1;
                }
            }
            
            dagger.image_index = 1;
            dagger.harm = dagger.HARM_OTHER;
            dagger.fightID = fightID;
            dagger.bounced = true;
            dagger.ignoreWalls = true;
        }
    }
}

var daggerExists = false;

with (o42_Dagger)
{
    if (fightID == other.fightID)
    {
        if (!deflected || !o42_Game.FASTER_WEAPONS)
            daggerExists = true;
    }
}

if (fire1 && !holdDown && !daggerExists && !disableSpecials && !inBlock && !coolDownTimer)
{
    if (!holdUp)
        scrSfx(o42_Game.soundJumperAttackA, 40);
    else
        scrSfx(o42_Game.soundJumperAttackB, 40);
    
    coolDownTimer = 24;
    invincible = 0;
    dagger = instance_create(x + (8 * faceDirection), y, o42_Dagger);
    
    if (verify(dagger))
    {
        scrJPlat_ObjectExitWall(dagger, true);
        dagger.deltaX = 4 * faceDirection;
        dagger.fightID = fightID;
        dagger.harm = dagger.HARM_OTHER;
        
        if (o42_Game.alt[fightID])
            dagger.sprite_index = s42_DaggerAlt;
        
        if (holdUp)
        {
            dagger.deltaX = 4 * faceDirection;
            dagger.shortThrow = true;
        }
    }
}
