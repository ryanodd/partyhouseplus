var _pri;

if (!killedByPlayer)
    _pri = 10;
else
    _pri = 50;

with (o47_Control)
    scrSfx(soundEnemyExplode[scrChoose(0, 1, 2)], _pri);

var _fx = scrFX(s47_Explosion, 1/3, x, y);
_fx.hspeed = -3;
_fx.depth = -50;

if (killedByPlayer)
{
    var _smokedir = hitangle * 22.5;
    scr47Fx(hitx, hity, s47_Smoke, 0.2, 1, 1, 0, _smokedir, 4, 0.1, 0);
    
    if (debrisindex >= 0)
    {
        if (debrisamount == 1)
        {
            var _x = x + scrIRandomRange(-8, 8);
            var _y = y + scrIRandomRange(-8, 8);
            var deb = instance_create(_x, _y, o47_Debris);
            deb.direction = _smokedir;
            deb.image_xscale = image_xscale;
            deb.image_index = debrisindex;
        }
        else if (debrisamount == 2)
        {
            var _x = x + scrIRandomRange(-8, 8);
            var _y = y + scrIRandomRange(-8, 8);
            var deb = instance_create(_x, _y, o47_Debris);
            deb.direction = _smokedir - 20;
            deb.image_xscale = -1;
            deb.image_index = debrisindex;
            _x = x + scrIRandomRange(-8, 8);
            _y = y + scrIRandomRange(-8, 8);
            deb = instance_create(_x, _y, o47_Debris);
            deb.direction = _smokedir + 20;
            deb.image_xscale = 1;
            deb.image_index = debrisindex;
        }
    }
}

instance_destroy();
