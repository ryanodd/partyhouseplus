if (!verify(oPlayer))
{
    t = 0;
    tDrain = 0;
    
    with (o03_Medusa)
        image_index = 0;
    
    trig = false;
    state = 0;
    exit;
}

if (state == 0)
{
    if (!trig)
    {
        t = 0;
    }
    else
    {
        trig = false;
        
        if (t++ >= dly)
        {
            t = 0;
            
            with (o03_Medusa)
                image_index = 1;
            
            state = 1;
        }
    }
}
else if (state == 1)
{
    if (trig)
    {
        trig = false;
        t = 0;
        
        if (tDrain++ >= 10)
        {
            tDrain = 0;
            
            if (oPlayer.fuel > 0)
            {
                with (o03_Medusa)
                    dFlash = 1;
                
                with (oPlayer)
                {
                    fuel -= 10;
                    fuel = ceil(fuel / 10) * 10;
                    fuel = max(fuel, 0);
                    fuelDist = 1;
                    
                    if (fuel > 0)
                    {
                        with (o03_Mas)
                            scrSfx(soundFuelLeech, 60);
                    }
                    else
                    {
                        with (o03_Mas)
                            scrSfx(soundNoFuel, 60);
                    }
                }
            }
        }
    }
    else if (t++ >= dly)
    {
        t = 0;
        tDrain = 0;
        
        with (o03_Medusa)
            image_index = 0;
        
        state = 0;
    }
}
