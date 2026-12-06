with (other)
{
    for (var i = 0; i < treasure; i++)
    {
        var n = rand(1, 16);
        
        if (y > 2160)
            n = rand(4, 16);
        
        with (o37_npcIsabelle)
        {
            if (point_distance(x, y, other.x, other.y) <= 200)
                n = rand(1, 16);
        }
        
        if (n <= 11)
        {
            var m = rand(1, 5);
            
            repeat (m)
            {
                ob = instance_create(x + 16, y + 16, o37___MoonDrop);
                ob.direction = rand(1, 360);
                ob.speed = rand(5, 10) * 0.1;
            }
        }
        else if (n == 12)
        {
            ob = instance_create(x + 16, y + 16, o37__Token);
            ob.direction = rand(1, 360);
            ob.speed = rand(4, 7) * 0.1;
        }
        else if (n == 13 || n == 14)
        {
            ob = instance_create(x + 16, y + 16, o37__MoonIngot);
            ob.direction = rand(1, 360);
            ob.speed = rand(4, 7) * 0.1;
        }
        else if (n == 15)
        {
            if (o37_Game.tMeat < o37_Game.meatMax)
            {
                ob = instance_create(x + 16, y + 16, o37__Meat);
                ob.direction = rand(1, 360);
                ob.speed = rand(4, 7) * 0.1;
            }
            else
            {
                ob = instance_create(x + 16, y + 16, o37__Token);
                ob.direction = rand(1, 360);
                ob.speed = rand(4, 7) * 0.1;
            }
        }
        else
        {
            ob = instance_create(x + 16, y + 16, o37_eDrip);
            ob.z = 0.1;
            ob.zVel = rand(2, 4);
            ob.direction = rand(1, 360);
            ob.speed = 0;
            ob.invincibility = 24;
            ob.moveCount = 32;
        }
    }
    
    instance_create(x + 16, y + 16, oFX_CloudPuff);
    var ob = instance_create(x, y, o37_fxTimed);
    
    if (type == 0)
    {
        if (verify(o37_Game))
            scrSfx(o37_Game.soundPotBreak, 40);
        
        ob.sprite_index = s37_envPotBreak;
    }
    else if (type == 1)
    {
        if (verify(o37_Game))
            scrSfx(o37_Game.soundChestBreak, 40);
        
        ob.sprite_index = s37_envChestBreak;
    }
    else if (type == 2)
    {
        if (verify(o37_Game))
            scrSfx(o37_Game.soundSkullBreak, 40);
        
        ob.sprite_index = s37_envSkullBreak;
    }
    
    ob.depth = 10000;
    instance_destroy();
}

if (speed > 0)
    instance_destroy();
