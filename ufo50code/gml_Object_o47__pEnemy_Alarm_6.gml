var _explosionTot = 4;

if (bossNum == 3)
    _explosionTot = 7;

lastexplosion++;

if (lastexplosion <= _explosionTot)
{
    repeat (3)
    {
        var _x = x + scrIRandomRange(-64, 64);
        var _y = y + scrIRandomRange(-16, 16);
        var _fx = scrFX(s47_Explosion, 1/3, _x, _y);
        _fx.hspeed = -3;
        _fx.depth = -50;
    }
    
    alarm[6] = 4;
}
else
{
    instance_destroy();
}
