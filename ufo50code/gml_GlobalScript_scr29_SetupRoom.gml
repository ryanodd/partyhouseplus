function scr29_SetupRoom()
{
    with (o29_NestRight)
    {
        var obj = instance_create(x, y, o29_Nest);
        
        with (obj)
            dir = RIGHT;
    }
    
    with (o29_NestLeft)
    {
        var obj = instance_create(x, y, o29_Nest);
        
        with (obj)
            dir = LEFT;
    }
    
    with (o29_RolloutRight)
    {
        var obj = instance_create(x, y, o29_Rollout);
        
        with (obj)
        {
            dir = RIGHT;
            killCredit = other.killCredit;
        }
    }
    
    with (o29_RolloutLeft)
    {
        var obj = instance_create(x, y, o29_Rollout);
        
        with (obj)
        {
            dir = LEFT;
            killCredit = other.killCredit;
        }
    }
    
    with (o29_FireballerRight)
    {
        var obj = instance_create(x, y, o29_Fireballer);
        
        with (obj)
            dir = 0;
    }
    
    with (o29_FireballerUp)
    {
        var obj = instance_create(x, y, o29_Fireballer);
        
        with (obj)
        {
            dir = 1;
            
            if (y >= 1464 && y <= 1540 && x >= 3640)
                TIME_TO_FIRE = 320;
        }
    }
    
    with (o29_FireballerLeft)
    {
        var obj = instance_create(x, y, o29_Fireballer);
        
        with (obj)
            dir = 2;
    }
    
    with (o29_FireballerDown)
    {
        var obj = instance_create(x, y, o29_Fireballer);
        
        with (obj)
            dir = 3;
    }
    
    with (o29_LaserRight)
    {
        var obj = instance_create(x, y, o29_Laser);
        
        with (obj)
            image_index = 0;
    }
    
    with (o29_LaserLeft)
    {
        var obj = instance_create(x, y, o29_Laser);
        
        with (obj)
            image_index = 1;
    }
    
    if (global.cheatID != 2)
    {
        with (o29_5Lives)
        {
            var obj = instance_create(x, y, o29_ExtraLives);
            
            with (obj)
                numLives = 5;
        }
        
        with (o29_3Lives)
        {
            var obj = instance_create(x, y, o29_ExtraLives);
            
            with (obj)
            {
                numLives = 3;
                image_index = 2;
            }
        }
        
        with (o29_10Lives)
        {
            var obj = instance_create(x, y, o29_ExtraLives);
            
            with (obj)
            {
                numLives = 10;
                image_index = 5;
            }
        }
    }
    
    with (o29_FloorPlateA)
    {
        var obj = instance_create(x, y, o29_FloorPlate);
        
        with (obj)
            type = 1;
    }
    
    with (o29_FloorPlateB)
    {
        var obj = instance_create(x, y, o29_FloorPlate);
        
        with (obj)
            type = 2;
    }
    
    with (o29_FloorPlateC)
    {
        var obj = instance_create(x, y, o29_FloorPlate);
        
        with (obj)
            type = 3;
    }
    
    with (o29_FloorPlateD)
    {
        var obj = instance_create(x, y, o29_FloorPlate);
        
        with (obj)
            type = 4;
    }
    
    with (o29_BlockGateClosedA)
    {
        var obj = instance_create(x, y, o29_BlockGateClosed);
        
        with (obj)
            type = 1;
    }
    
    with (o29_BlockGateClosedB)
    {
        var obj = instance_create(x, y, o29_BlockGateClosed);
        
        with (obj)
            type = 2;
    }
    
    with (o29_BlockGateClosedC)
    {
        var obj = instance_create(x, y, o29_BlockGateClosed);
        
        with (obj)
            type = 3;
    }
    
    with (o29_BlockGateClosedD)
    {
        var obj = instance_create(x, y, o29_BlockGateClosed);
        
        with (obj)
            type = 4;
    }
    
    with (o29_BlockGateOpenA)
    {
        var obj = instance_create(x, y, o29_BlockGateOpen);
        
        with (obj)
            type = 1;
    }
    
    with (o29_BlockGateOpenB)
    {
        var obj = instance_create(x, y, o29_BlockGateOpen);
        
        with (obj)
            type = 2;
    }
    
    with (o29_BlockGateOpenC)
    {
        var obj = instance_create(x, y, o29_BlockGateOpen);
        
        with (obj)
            type = 3;
    }
    
    with (o29_BlockGateOpenD)
    {
        var obj = instance_create(x, y, o29_BlockGateOpen);
        
        with (obj)
            type = 4;
    }
    
    rng_seed(3916);
    
    with (o29_Block)
    {
        image_index = scrChoose(0, 1);
        
        if (instance_place(x, y, o29__Water))
            image_index += 2;
    }
    
    with (o29_SmallBlock)
    {
        image_index = scrChoose(0, 1);
        
        if (instance_place(x, y, o29__Water))
            image_index += 2;
    }
    
    for (var i = 0; i < array_length(objList); i++)
        instance_deactivate_object(objList[i]);
}
