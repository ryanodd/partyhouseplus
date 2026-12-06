if (collision_line(x, y + 48, x, y - 100, o03_BasketBall, 0, 1))
    goalCheatCheck = true;

if (collision_line(x, y + 48, x, y + 1000, o03_BasketBall, 0, 1))
    goalCheatCheck = false;

if (goalCheatCheck)
{
    var _target = collision_line(x, y + 48, x + 32, y + 48, o03_BasketBall, 0, 1);
    
    if (verify(_target))
    {
        with (o03_Mas)
            scrSfx(soundDamage, 40);
        
        dflash = 20;
        goalNum++;
        goalCheatCheck = false;
        
        with (_target)
            alarm[0] = 45;
        
        if (goalNum >= 3)
            _target.doneboss = true;
        
        switch (goalNum)
        {
            case 1:
                i = 0;
                alarm[2] = 10;
                break;
            
            case 2:
                alarm[0] = 60;
                image_index = 1;
                break;
            
            case 3:
                with (o03_Mas)
                    ufoFuelUse = false;
                
                with (o03_Ufo)
                    fuelUse = false;
                
                alarm[0] = 0;
                alarm[1] = 240;
                
                with (o03_HoopBullet)
                    instance_destroy();
                
                with (o03_eSpikeBall)
                    instance_destroy();
                
                break;
        }
    }
}

if (goalNum == 2)
{
    if (charge)
        t++;
}
