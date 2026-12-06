with (o45_ePyrat)
{
    if (hp <= 0)
        exit;
}

with (o45_eDoctor)
{
    if (hp <= 0)
        exit;
}

if (in_cutscene != 0)
    exit;

if (o45__Game.hp <= 0)
    exit;

o45__Game.hp = max(o45__Game.hp - damageFor, 0);

if (o45__Game.hp < 1)
{
    with (o45__Game)
        scrSfx(soundOctavioDie, 80, false, false);
    
    vspd = -4;
    
    if (faceLeft)
        hspd = 4;
    else
        hspd = -4;
    
    invincibility = 999;
    stunned = true;
    o45__Game.buttonDelay = 120;
}
else
{
    with (o45__Game)
        scrSfx(soundPlayerDamage, 50);
    
    state = STATE_JUMP;
    
    if (other.x > x)
        hspd = -2;
    else
        hspd = 2;
    
    invincibility = 50;
    blink = 50;
    alarm[11] = 1;
}
