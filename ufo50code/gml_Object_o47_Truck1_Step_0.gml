event_inherited();
var _hpBreak = hpdefault - 15;

if (!breaking)
    image_index %= 2;

if (hitstun)
{
    x += (spawnSide * 0.25);
    
    if (vspeed > 0.5)
        vspeed = 0.5;
}

if (hp <= _hpBreak)
{
    if (!breaking)
    {
        with (o47_Control)
            scrSfx(soundEnemyBreak, 50);
        
        breaking = true;
        
        if (spawnSide == 1)
            hspeed = -1.2;
        else
            hspeed = 0.3;
        
        vspeed = -3.6;
        gravity = 0.08;
        var _fx = scrFX(s47_Explosion, 1/3, x, y);
        _fx.hspeed = -3;
        _fx.depth = -50;
        image_index = 2;
        image_speed = 0;
    }
    
    if (scrIRandomRange(0, 5) == 0)
    {
        var _xFx = x + scrRandomRange(-4, 4);
        var _yFx = y + scrRandomRange(-4, 4);
        var _fx = scrFX(s47_ExplosionSmall, 1, _xFx, _yFx);
        _fx.depth = -100;
    }
    
    if ((y + vspeed) > glv)
    {
        with (o47_Control)
            scrSfx(soundEnemyBounceNormal[scrChoose(0, 1, 2)], 50);
        
        y = glv;
        var _fx = scrFX(s47_Explosion, 1/3, x, y);
        _fx.hspeed = -3;
        _fx.depth = -50;
        hspeed -= 0.4;
        
        if (bouncetimes == 0)
            vspeed = -3;
        else if (bouncetimes == 1)
            vspeed = -2;
        else if (bouncetimes == 2)
            vspeed = -1;
        
        bouncetimes++;
        
        if (bouncetimes >= 3)
        {
            _fx = scrFX(s47_Explosion, 1/3, x, y);
            _fx.hspeed = -3;
            _fx.depth = -50;
            event_user(0);
        }
    }
}
