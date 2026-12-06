with (oPlayer)
    hp = 1;

var _x = x + scrIRandomRange(-64, 64);
var _y = y + scrIRandomRange(-16, 16);
var _fx = scrFX(s47_Explosion, 1/3, _x, _y);
_fx.hspeed = -3;
_fx.depth = -50;
var _explosionTot = 16;

if (bossNum == 3)
    _explosionTot = 20;

deathexplosions++;

if (deathexplosions <= _explosionTot)
{
    alarm[5] = 7 + (deathexplosions / 2);
}
else
{
    with (o47_Control)
        scrSfx(soundScreenTurnWhite, 80);
    
    instance_create(x, y, o47_BossExplosion);
    alarm[6] = 20;
    death = 2;
}
