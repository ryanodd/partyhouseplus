function scr12_GetTownName(arg0)
{
    var _result;
    
    switch (arg0)
    {
        case 1:
            _result = scrString("town_pleasant");
            break;
        
        case 2:
            _result = scrString("town_santonio");
            break;
        
        case 3:
            _result = scrString("town_heston");
            break;
        
        case 4:
            _result = scrString("town_auster");
            break;
        
        case 5:
            _result = scrString("town_fortjason");
            break;
        
        case 6:
            _result = scrString("town_riovalle");
            break;
        
        case 7:
            _result = scrString("town_elpasaje");
            break;
        
        case 8:
            _result = scrString("town_lawbuck");
            break;
        
        case 9:
            _result = scrString("town_agartha");
            break;
        
        case 102:
            _result = scrString("town_francesco");
            break;
        
        default:
            _result = "???";
            break;
    }
    
    return _result;
}
