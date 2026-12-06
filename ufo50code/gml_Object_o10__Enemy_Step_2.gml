if (global.textboxExists || global.g10_bosslightExists)
{
    x = xprevious;
    y = yprevious;
    exit;
}

if (hp < 1)
{
    if (invincibility >= 0)
    {
        scrSfx(soundDie, 50);
        
        for (var i = 0; i < 8; i++)
        {
            var fx = instance_create(round(x + lengthdir_x(12, i * 45)), round(y + lengthdir_y(12, i * 45)), oFX_Delay);
            fx.alarm[0] = i * 4;
            fx.createSpr = sFX_WhiteBall;
        }
        
        invincibility = -1200;
    }
    
    if (room != rm10_SubHunt3)
    {
        with (instance_create(x, y, o10_Friendly))
        {
            type = other.type;
            
            if (place_meeting(x, y, obj_floor))
                instance_destroy();
        }
    }
    
    if (rng_random_int(1, 10) == 1)
        instance_create(x, y, o10_FuelPip);
    
    instance_destroy();
}
