if (!scrOnScreenEx(abs(zHeight)))
    instance_destroy();

var _d = false;
zHeight = max(zHeight + zSpeed, zGround);
zSpeed += zGrav;

if (zHeight == zGround && (destOnGround || position_meeting(x, y, o32_dWaterWay)))
    _d = true;
else if (zHeight == 0)
    speed *= 0.8;

if (destOnWall && place_meeting(x, y, oBlockPar))
    _d = true;

if (hitEnemies && ((zHeight < 8 && zSpeed <= 0) || (zHeight > 8 && zSpeed >= 0)))
{
    var enemy = instance_place(x, y, o32__enemyPar);
    
    with (enemy)
    {
        if (other.owner != id)
        {
            if (abs(zHeight - other.zHeight) < 8)
                event_user(0);
        }
    }
}

var player = instance_place(x, y, o32_Player);

if (instance_exists(player))
{
    if (abs(zHeight - player.zHeight) < 8)
    {
        with (player)
        {
            if (tIframes == 0)
            {
                event_user(2);
                
                if (!death)
                {
                    with (o32_Mas)
                        scrSfx(soundPlayerDamage, 50);
                }
            }
        }
        
        instance_destroy();
    }
}

if (_d)
{
    scrFX(s32_FxImpact, 0.5, round(x), round(y));
    instance_destroy();
    exit;
}

if (hitspot_x != -1)
{
    x = lerp(xstart, hitspot_x, 1 - (zHeight / 48));
    hspeed = 0;
}

if (hitspot_y != -1)
{
    y = lerp(ystart, hitspot_y, 1 - (zHeight / 48));
    vspeed = 0;
}

if (lifetime != -1)
{
    alarm[0] = lifetime;
    lifetime = -1;
}
