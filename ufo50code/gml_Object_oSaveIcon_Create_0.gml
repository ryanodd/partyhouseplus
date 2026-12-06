image_speed = 0.2;
type = 0;
xOff = 16;
yOff = 16;

if (instance_number(oSaveIcon) > 1)
{
    var _highestType = -1;
    
    with (oSaveIcon)
    {
        if (type > _highestType)
            _highestType = type;
    }
    
    with (oSaveIcon)
    {
        if (type < _highestType)
            instance_destroy();
    }
    
    if (instance_number(oSaveIcon) > 1)
        instance_destroy();
}

depth = -20000;
