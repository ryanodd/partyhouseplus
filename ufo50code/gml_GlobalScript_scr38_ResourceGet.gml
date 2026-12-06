function scr38_ResourceGet(arg0, arg1)
{
    var _resourceType = arg0;
    var _resourceAdd = arg1;
    var _TYPE_COIN = 0;
    var _TYPE_FUEL = 1;
    
    if (_resourceType == _TYPE_COIN)
    {
        global.g38_coin += _resourceAdd;
        global.g38_coin = min(global.g38_coin, 9999);
        
        with (o38_Mas)
        {
            coinBuffer += _resourceAdd;
            tResourceBuffer = 90;
        }
        
        exit;
    }
    
    if (_resourceType == _TYPE_FUEL)
    {
        global.g38_fuel += _resourceAdd;
        global.g38_fuel = min(global.g38_fuel, global.g38_fuelMax);
        
        with (o38_Mas)
        {
            fuelBuffer += _resourceAdd;
            tResourceBuffer = 90;
        }
        
        exit;
    }
}
