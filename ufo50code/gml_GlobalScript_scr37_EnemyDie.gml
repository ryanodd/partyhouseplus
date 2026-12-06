function scr37_EnemyDie()
{
    if (object_index == o37_eUnktomi)
        exit;
    
    var dropSpeedMultiplier = 0.1;
    var bigSpeedMultiplier = 0.05;
    var goldStatueSpeedMultiplier = 0.01;
    
    if (treasure == -1)
    {
        var n = rand(1, 100);
        
        if (n < 100)
        {
            repeat (3)
            {
                var ob = instance_create(x, y, o37___MoonDrop);
                ob.direction = rand(1, 360);
                ob.speed = rand(5, 10) * dropSpeedMultiplier;
            }
        }
        else
        {
            var ob = instance_create(x, y, o37__MoonIngot);
            ob.direction = rand(1, 360);
            ob.speed = rand(5, 10) * bigSpeedMultiplier;
        }
        
        instance_create(x, y, oFX_CloudPuff);
    }
    else if (treasure == 0)
    {
        var n = rand(1, 10);
        
        if (n <= 7)
        {
            for (var i = 0; i < 5; i++)
            {
                var ob = instance_create(x, y, o37___MoonDrop);
                ob.direction = rand(1, 360);
                ob.speed = rand(5, 10) * dropSpeedMultiplier;
            }
        }
        else if (n == 8)
        {
            var ob = instance_create(x, y, o37__Token);
            ob.direction = rand(1, 360);
            ob.speed = rand(5, 10) * bigSpeedMultiplier;
        }
        else if (n == 9)
        {
            var ob = instance_create(x, y, o37__Meat);
            ob.direction = rand(1, 360);
            ob.speed = rand(5, 10) * bigSpeedMultiplier;
        }
        else if (n == 10)
        {
            var reps = rand(1, 2);
            
            repeat (reps)
            {
                var ob = instance_create(x, y, o37__MoonIngot);
                ob.direction = rand(1, 360);
                ob.speed = rand(5, 10) * bigSpeedMultiplier;
            }
        }
        
        instance_create(x, y, oFX_ExplosionBig);
    }
    else if (treasure == 1)
    {
        var n = rand(1, 8);
        var m = rand(1, 3);
        
        if (n <= 4)
        {
            repeat (20)
            {
                var ob = instance_create(x, y, o37___MoonDrop);
                ob.direction = rand(1, 360);
                ob.speed = rand(5, 10) * dropSpeedMultiplier;
            }
        }
        else if (n == 5)
        {
            repeat (m)
            {
                var ob = instance_create(x, y, o37__Token);
                ob.direction = rand(1, 360);
                ob.speed = rand(5, 10) * bigSpeedMultiplier;
            }
        }
        else if (n == 6 || n == 7)
        {
            repeat (m)
            {
                var ob = instance_create(x, y, o37__MoonIngot);
                ob.direction = rand(1, 360);
                ob.speed = rand(5, 10) * bigSpeedMultiplier;
            }
        }
        else
        {
            var ob = instance_create(x, y, o37__Meat);
            ob.direction = rand(1, 360);
            ob.speed = rand(5, 10) * bigSpeedMultiplier;
        }
        
        instance_create(x, y, oFX_ExplosionBig);
    }
    else if (treasure == 2)
    {
        var ob = instance_create(x, y, o37__Energy);
        ob.direction = rand(1, 360);
        ob.speed = rand(5, 10) * bigSpeedMultiplier;
        
        repeat (20)
        {
            var n = rand(1, 16);
            
            if (n == 15)
            {
                ob = instance_create(x, y, o37__MoonIngot);
                ob.direction = rand(1, 360);
                ob.speed = rand(5, 10) * bigSpeedMultiplier;
            }
            else if (n == 16)
            {
                ob = instance_create(x, y, o37__Meat);
                ob.direction = rand(1, 360);
                ob.speed = rand(5, 10) * bigSpeedMultiplier;
            }
            else if (n == 14)
            {
                ob = instance_create(x, y, o37__Token);
                ob.direction = rand(1, 360);
                ob.speed = rand(5, 10) * bigSpeedMultiplier;
            }
            else
            {
                ob = instance_create(x, y, o37___MoonDrop);
                ob.direction = rand(1, 360);
                ob.speed = rand(5, 10) * dropSpeedMultiplier;
            }
        }
        
        instance_create(x, y, oFX_ExplosionBig);
    }
    else if (treasure == 13)
    {
        repeat (6)
        {
            ob = instance_create(x, y, o37__Energy);
            ob.direction = rand(1, 360);
            ob.speed = rand(5, 10) * bigSpeedMultiplier;
        }
        
        var ob = instance_create(x, y, o37__Gold);
        ob.direction = rand(1, 360);
        ob.speed = rand(3, 8) * goldStatueSpeedMultiplier;
        instance_create(x, y, oFX_ExplosionBig);
    }
    else
    {
        instance_create(x, y, oFX_ExplosionBig);
    }
    
    instance_destroy();
}
