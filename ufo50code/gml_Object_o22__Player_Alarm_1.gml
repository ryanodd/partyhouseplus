o22_Ball.x = x + (24 * faceDir);
o22_Ball.stopped = false;

if (resist <= 4)
{
    scrSfx(sfx_boost00c, 71);
    o22_Ball.hspeed = other.faceDir * (other.resist - 6);
    scr22_SwitchState(STATE_STUNNED);
    stunCount = 48;
    stunSprite = true;
    stopped = false;
}
else
{
    scrSfx(sfx_jump01, 71);
    scr22_SwitchState(STATE_ACTIVE);
    slashing = SLASH_TIME;
    o22_Ball.hitDir = faceDir;
    o22_Ball.hspeed = faceDir * resist;
    
    if (holdUp)
        o22_Ball.vspeed -= statControl;
    
    if (holdDown)
        o22_Ball.vspeed += statControl;
}

if (resist < 8)
{
    o22_Ball.zVel = 4 - (resist / 2);
    o22_Ball.z = 24;
}

resist = 0;
resistShake = 8;
