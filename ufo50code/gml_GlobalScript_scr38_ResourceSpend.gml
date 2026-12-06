function scr38_ResourceSpend(arg0, arg1)
{
    var _resourceType = arg0;
    var _resourceSpend = arg1;
    var _TYPE_COIN = 0;
    var _TYPE_FUEL = 1;
    
    if (_resourceType == _TYPE_COIN)
    {
        global.g38_coin -= _resourceSpend;
        global.g38_coin = max(global.g38_coin, 0);
        
        with (o38_Mas)
        {
            coinDisplay -= _resourceSpend;
            coinDisplay = max(coinDisplay, 0);
        }
        
        exit;
    }
    
    if (_resourceType == _TYPE_FUEL)
    {
        global.g38_fuel -= _resourceSpend;
        global.g38_fuel = max(global.g38_fuel, 0);
        
        with (o38_Mas)
        {
            fuelDisplay -= _resourceSpend;
            fuelDisplay = max(fuelDisplay, 0);
        }
        
        exit;
    }
}
