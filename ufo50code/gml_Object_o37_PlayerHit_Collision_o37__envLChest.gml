if (verify(o37_Game))
    scrSfx(o37_Game.soundChestBreak, 40);

with (other)
{
    if (treasure == 1)
    {
        ob = instance_create(x + 16, y + 16, o37___MoonDrop);
        ob.direction = rand(1, 360);
        ob.speed = rand(5, 10) * 0.1;
    }
    else if (treasure == 2)
    {
        repeat (2)
        {
            ob = instance_create(x + 16, y + 16, o37__Token);
            ob.direction = rand(1, 360);
            ob.speed = rand(5, 10) * 0.1;
        }
    }
    else if (treasure == 3)
    {
        ob = instance_create(x + 16, y + 16, o37__Meat);
        ob.direction = rand(1, 360);
        ob.speed = rand(5, 10) * 0.1;
    }
    else if (treasure == 4)
    {
        repeat (4)
        {
            ob = instance_create(x + 16, y + 16, o37__MoonIngot);
            ob.direction = rand(1, 360);
            ob.speed = rand(5, 10) * 0.1;
        }
    }
    else if (treasure == 5)
    {
        repeat (8)
        {
            ob = instance_create(x + 16, y + 16, o37__MoonIngot);
            ob.direction = rand(1, 360);
            ob.speed = rand(5, 10) * 0.1;
        }
    }
    else
    {
        ob = instance_create(x + 16, y + 16, o37_eDrip);
        ob.z = 0.1;
        ob.zVel = rand(2, 4);
        ob.speed = 0;
        ob.direction = rand(1, 360);
        ob.invincibility = 24;
        ob.moveCount = 32;
        ob.treasure = -2;
    }
    
    with (o37__envLChest)
    {
        if (id != other.id)
        {
            instance_create(x + 16, y + 16, oFX_CloudPuff);
            instance_destroy();
        }
    }
    
    var ob = instance_create(x, y, o37_fxTimed);
    ob.sprite_index = s37_envChestBreak;
    instance_destroy();
}

if (speed > 0)
    instance_destroy();
