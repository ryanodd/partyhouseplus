depth = camera_get_view_y(view_get_camera(0)) - y;
b = ++b % 10;
var bullet = instance_place(x, y, o31__eBulletPar);
var enemy = instance_place(x, y, oEnemy);
var _hit = false;

if (instance_exists(bullet))
{
    if (bullet.destroyOnTouch)
    {
        with (bullet)
            instance_destroy();
        
        _hit = true;
    }
}
else if (instance_exists(enemy))
{
    if (enemy.invincible == 0)
    {
        with (enemy)
            scr31_eDamage(3);
        
        _hit = true;
    }
}

if (_hit)
{
    life--;
    var fx = scrFX(s31_Flare, 1, x, y);
    fx.depth = -1;
    var _x = x + scrChoose(-6, -4, -2, 2, 4, 6);
    var _y = y + scrChoose(-6, -4, -2, 2, 4, 6);
    fx = scrFX(s31_FxSparkB1, 1/3, _x, _y);
    fx.depth = -2;
    
    if (life < 1)
    {
        with (dad)
        {
            shieldCount--;
            
            if (shieldCount == 0)
                global.g31_powerup[nPlayer][UnknownEnum.Value_3] = 0;
        }
        
        instance_destroy();
    }
}

enum UnknownEnum
{
    Value_3 = 3
}
