function scr37_DropResources()
{
    if (o37_Game.tDrops > 0)
    {
        for (i = 0; i < min(50, o37_Game.tDrops); i++)
        {
            ob = instance_create(x, y, o37___MoonDrop);
            ob.direction = rand(1, 360);
            ob.speed = rand(5, 20) * 0.1;
            ob.vacuum = false;
        }
        
        o37_Game.tDrops = 0;
    }
    
    if (o37_Game.tIngots > 0)
    {
        for (i = 0; i < min(50, o37_Game.tIngots); i++)
        {
            ob = instance_create(x, y, o37__MoonIngot);
            ob.direction = rand(1, 360);
            ob.speed = rand(5, 10) * 0.1;
            ob.vacuum = false;
        }
        
        o37_Game.tIngots = 0;
    }
    
    if (o37_Game.tScience > 0)
    {
        for (i = 0; i < min(50, o37_Game.tScience); i++)
        {
            ob = instance_create(x, y, o37__Science);
            ob.direction = rand(1, 360);
            ob.speed = rand(5, 10) * 0.1;
            ob.vacuum = false;
        }
        
        o37_Game.tScience = 0;
    }
    
    if (o37_Game.tSilk > 0)
    {
        for (i = 0; i < min(50, o37_Game.tSilk); i++)
        {
            ob = instance_create(x, y, o37__Silk);
            ob.direction = rand(1, 360);
            ob.speed = rand(5, 10) * 0.1;
            ob.vacuum = false;
        }
        
        o37_Game.tSilk = 0;
    }
    
    if (o37_Game.tTokens > 0)
    {
        for (i = 0; i < min(50, o37_Game.tTokens); i++)
        {
            ob = instance_create(x, y, o37__Token);
            ob.direction = rand(1, 360);
            ob.speed = rand(5, 10) * 0.1;
            ob.vacuum = false;
        }
        
        o37_Game.tTokens = 0;
    }
    
    if (o37_Game.tMeat > 0)
    {
        for (i = 0; i < min(50, o37_Game.tMeat); i++)
        {
            ob = instance_create(x, y, o37__Meat);
            ob.direction = rand(1, 360);
            ob.speed = rand(5, 10) * 0.1;
            ob.vacuum = false;
        }
        
        o37_Game.tMeat = 0;
    }
    
    if (o37_Game.tGear > 0)
    {
        ob = instance_create(x, y, o37__MoonIngot);
        ob.sprite_index = s37_Gear;
        ob.direction = rand(1, 360);
        ob.speed = rand(5, 10) * 0.1;
        ob.vacuum = false;
        o37_Game.tGear = 0;
    }
    
    if (o37_Game.tShipPart1 > 0)
    {
        ob = instance_create(x, y, o37__MoonIngot);
        ob.sprite_index = s37_ShipPart1;
        ob.direction = rand(1, 360);
        ob.speed = rand(5, 10) * 0.1;
        ob.vacuum = false;
        o37_Game.tShipPart1 = 0;
    }
    
    if (o37_Game.tShipPart2 > 0)
    {
        ob = instance_create(x, y, o37__MoonIngot);
        ob.sprite_index = s37_ShipPart2;
        ob.direction = rand(1, 360);
        ob.speed = rand(5, 10) * 0.1;
        ob.vacuum = false;
        o37_Game.tShipPart2 = 0;
    }
    
    if (o37_Game.tShipPart3 > 0)
    {
        ob = instance_create(x, y, o37__MoonIngot);
        ob.sprite_index = s37_ShipPart3;
        ob.direction = rand(1, 360);
        ob.speed = rand(5, 10) * 0.1;
        ob.vacuum = false;
        o37_Game.tShipPart3 = 0;
    }
    
    if (o37_Game.tLetter > 0)
    {
        ob = instance_create(x, y, o37__Letter);
        ob.direction = rand(1, 360);
        ob.speed = rand(5, 10) * 0.1;
        ob.vacuum = false;
        o37_Game.tLetter = 0;
    }
    
    if (o37_Game.tGun > 0)
    {
        ob = instance_create(x, y, o37__Gun);
        ob.direction = rand(1, 360);
        ob.speed = rand(5, 10) * 0.1;
        ob.vacuum = false;
        o37_Game.tGun = 0;
    }
    
    if (o37_Game.tGold > 0)
    {
        ob = instance_create(x, y, o37__Gold);
        ob.direction = rand(1, 360);
        ob.speed = rand(5, 10) * 0.1;
        ob.vacuum = false;
        o37_Game.tGold = 0;
    }
}
