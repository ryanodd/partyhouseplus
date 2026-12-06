if (global.currGameID == 38)
{
    if (global.g38_fuel > 0)
    {
        scr38_ResourceSpend(1, fuelDrain);
        
        if (global.g38_fuel <= fuelLowThreshold && (fuel % 100) == 0)
        {
            with (o38_Mas)
                scrSfx(soundLowFuelWarn, 50);
            
            noFuelFxTrig = true;
        }
        
        exit;
    }
    
    if (global.g38_coin > 0)
    {
        scr38_ResourceSpend(0, 1);
        thrusterFxTrig = false;
        
        if ((global.g38_coin % 24) == 0)
        {
            with (o38_Mas)
                scrSfx(soundNoFuelWarn, 50);
            
            noFuelFxTrig = true;
        }
        
        if ((global.g38_coin % 8) == 0)
        {
            with (instance_create_depth(x, y, 0, o38_CoinFX))
            {
                sprite_index = s38_CoinFX;
                size = 0;
                xsp = scrChoose(-0.4, -0.2, -0.1, 0.1, 0.2, 0.4);
                ysp = 0.5;
            }
        }
    }
}
