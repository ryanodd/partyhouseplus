if (!instance_exists(o47_KingSquid))
{
    instance_destroy();
    exit;
}

with (o47_Control)
    scrSfx(soundKingSquidShoot, 60);

y = o47_KingSquid.y + 48;

switch (sequence)
{
    case 0:
        switch (sequenceCount)
        {
            case 0:
                var myInk = instance_create(x, y, o47_KingInk);
                
                if (verify(myInk))
                {
                    myInk.direction = 90 + (10 * flip);
                    myInk.speed = inksp;
                }
                
                alarm[0] = 5;
                break;
            
            case 1:
                var myInk = instance_create(x, y, o47_KingInk);
                
                if (verify(myInk))
                {
                    myInk.direction = 90;
                    myInk.speed = inksp;
                }
                
                alarm[0] = 5;
                break;
            
            case 2:
                var myInk = instance_create(x, y, o47_KingInk);
                
                if (verify(myInk))
                {
                    myInk.direction = 90 - (10 * flip);
                    myInk.speed = inksp;
                }
                
                alarm[0] = 5;
                instance_destroy();
                break;
        }
        
        break;
    
    case 1:
        var myInk = instance_create(x, y, o47_KingInk);
        
        if (verify(myInk))
        {
            myInk.direction = 90;
            myInk.speed = inksp;
        }
        
        myInk = instance_create(x, y, o47_KingInk);
        
        if (verify(myInk))
        {
            myInk.direction = 110;
            myInk.speed = inksp;
        }
        
        myInk = instance_create(x, y, o47_KingInk);
        
        if (verify(myInk))
        {
            myInk.direction = 70;
            myInk.speed = inksp;
        }
        
        myInk = instance_create(x, y, o47_KingInk);
        
        if (verify(myInk))
        {
            myInk.direction = 125;
            myInk.speed = inksp * 0.875;
        }
        
        myInk = instance_create(x, y, o47_KingInk);
        
        if (verify(myInk))
        {
            myInk.direction = 55;
            myInk.speed = inksp * 0.875;
        }
        
        instance_destroy();
        break;
    
    case 2:
        switch (sequenceCount)
        {
            case 0:
                var myInk = instance_create(x, y, o47_KingInk);
                
                if (verify(myInk))
                {
                    myInk.direction = 90 + (30 * flip);
                    myInk.speed = inksp;
                }
                
                alarm[0] = 5;
                break;
            
            case 1:
                var myInk = instance_create(x, y, o47_KingInk);
                
                if (verify(myInk))
                {
                    myInk.direction = 90 + (10 * flip);
                    myInk.speed = inksp;
                }
                
                alarm[0] = 5;
                break;
            
            case 2:
                var myInk = instance_create(x, y, o47_KingInk);
                
                if (verify(myInk))
                {
                    myInk.direction = 90 - (10 * flip);
                    myInk.speed = inksp;
                }
                
                alarm[0] = 5;
                break;
            
            case 3:
                var myInk = instance_create(x, y, o47_KingInk);
                
                if (verify(myInk))
                {
                    myInk.direction = 90 - (30 * flip);
                    myInk.speed = inksp;
                }
                
                alarm[0] = 5;
                instance_destroy();
                break;
        }
        
        break;
        break;
}

sequenceCount++;
