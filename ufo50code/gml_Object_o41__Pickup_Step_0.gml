if (!disableMovement)
{
    event_inherited();
    
    if (jumpDownTimer)
    {
        ignoreFloor = true;
        jumpDownTimer--;
        
        if (jumpDownTimer <= 0)
            ignoreFloor = false;
    }
}

var explosion = instance_place(x, y, o41_Explosion);

if (verify(explosion) && vulnerable && !hurtTimer)
{
    if (explosion.damage > 0)
    {
        hurtTimer = 32;
        hp -= explosion.damage;
        explosion.damage = 0;
    }
}

var proj = instance_place(x, y, o41__Projectile);

if (verify(proj) && !hurtTimer)
{
    if (proj.owner != id)
    {
        if ((proj.object_index == o41_AcidDrop || proj.object_index == o41_WaterDrop || proj.object_index == o41_HoneyDrop) && (object_index == o41_Jar || object_index == o41_JarWater || object_index == o41_JarAcid || object_index == o41_JarHoney))
        {
            if (object_index == o41_Jar)
            {
                if (proj.object_index == o41_AcidDrop)
                {
                    instance_create(x, y, o41_JarAcid);
                    instance_destroy();
                    
                    with (proj)
                        instance_destroy();
                    
                    exit;
                }
                
                if (proj.object_index == o41_WaterDrop)
                {
                    instance_create(x, y, o41_JarWater);
                    instance_destroy();
                    
                    with (proj)
                        instance_destroy();
                    
                    exit;
                }
                
                if (proj.object_index == o41_HoneyDrop)
                {
                    instance_create(x, y, o41_JarHoney);
                    instance_destroy();
                    
                    with (proj)
                        instance_destroy();
                    
                    exit;
                }
            }
            else
            {
                with (proj)
                    instance_destroy();
            }
        }
        else if (vulnerable)
        {
            hurtTimer = 32;
            hp -= proj.damage;
            
            with (proj)
                instance_destroy();
        }
        else
        {
            with (o41_Game)
                scrSfx(soundEnemyInvulnerable, 50);
            
            with (proj)
                instance_destroy();
        }
    }
}

var pointyLeap = instance_place(x, y, o41_Enemy6DamageZone);

if (verify(pointyLeap) && vulnerable && !hurtTimer)
{
    hurtTimer = 32;
    hp -= pointyLeap.damage;
}

if (vulnerable)
{
    if (hurtTimer)
    {
        hurtTimer--;
        isFlickering = true;
    }
    else
    {
        isFlickering = false;
    }
}
else
{
    isFlickering = false;
}

if (deltaX != 0 || deltaY != 0)
{
    var drop = instance_create(x, y, o41__Thrown);
    scr41_ObjectCopy(id, drop);
    
    with (drop)
    {
        deltaX = other.deltaX;
        deltaY = other.deltaY;
    }
    
    instance_destroy();
}

if (hp <= 0)
{
    if (spawnObj != -4)
    {
        repeat (spawnCount)
        {
            var child = instance_create(x + spawnShiftX, y + spawnShiftY, spawnObj);
            
            with (child)
            {
                if (category == CAT_CREATURE)
                    hurtTimer = 32;
                
                image_index = other.spawnImage;
                seed = other.seed;
                
                if (script_exists(other.spawnScript))
                    script_execute(other.spawnScript, other.spawnVar);
            }
        }
    }
    
    if (explosive)
    {
        with (o41_Game)
            scrSfx(soundExplosionBig, 75);
        
        for (var i = -32; i <= 32; i += 16)
        {
            for (var j = -32; j <= 32; j += 16)
            {
                var explode = instance_create(x + i, y + j, o41_Explosion);
                
                with (explode)
                    damage = 50;
            }
        }
    }
    
    if (nuclear)
    {
        with (o41_Game)
        {
            scrSfx(soundExplosionNuclear, 76);
            nuclearBlast = 160;
        }
    }
    
    if (!noShards)
    {
        if (scr41_OnScreen(id))
        {
            with (o41_Game)
                scrSfx(soundObjectBreak[scrChoose(0, 1, 2)], 45);
        }
        
        scr41_ObjectExplode(id);
    }
    
    instance_destroy();
    exit;
}
