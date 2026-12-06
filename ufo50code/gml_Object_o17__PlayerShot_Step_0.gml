if (extraDamage > 0)
{
    extraDamage -= 2;
    extraDamage = max(extraDamage, 0);
}

var o = instance_place(x, y, o17__Enemy);

if (verify(o))
{
    if (o.y > 8)
    {
        if (o.invincibility == 0)
        {
            o.hp -= floor(damage + extraDamage);
            o.blink = o.blinkTime;
        }
        
        if (sprite_index == s17_p3missile)
            instance_create(x, y, o17_ExplosionGen);
        else
            scrFX(sFX_HitSmall, 0.5, x, y);
        
        if (destroyOnImpact)
        {
            instance_destroy();
            exit;
        }
    }
}

o = instance_place(x, y, o17__Obstacle);

if (verify(o))
{
    if (o.y > 8)
    {
        if (o.invincibility == 0)
        {
            o.hp -= floor(damage + extraDamage);
            o.blink = o.blinkTime;
        }
        
        if (sprite_index == s17_p3missile)
            instance_create(x, y, o17_ExplosionGen);
        else
            scrFX(sFX_HitSmall, 0.5, x, y);
        
        if (destroyOnImpact)
        {
            instance_destroy();
            exit;
        }
    }
}

if (timeOut != -1)
{
    if (timeOut-- <= 0)
        instance_destroy();
}

if (y < 0)
    instance_destroy();
