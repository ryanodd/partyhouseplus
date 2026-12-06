function scrMenuItem()
{
    itemType[menuIndex] = argument[0];
    itemName[menuIndex] = "";
    itemIndex[menuIndex] = 0;
    itemValues[menuIndex] = array_create(0);
    itemSelectable[menuIndex] = false;
    itemHeight[menuIndex] = MENU_MEDIUM_SPACER;
    
    if (argument[0] == TYPE_EMPTY)
        itemSelectable[menuIndex] = false;
    
    if (argument[0] == TYPE_SINGLE)
    {
        itemName[menuIndex] = argument[1];
        itemSelectable[menuIndex] = true;
    }
    
    if (argument[0] == TYPE_SINGLE_CONFIRM)
    {
        itemName[menuIndex] = argument[1];
        itemSelectable[menuIndex] = true;
        var _values = false;
        _values[0] = argument[2];
        itemValues[menuIndex] = _values;
    }
    
    if (argument[0] == TYPE_DUAL || argument[0] == TYPE_DUAL_CENTER)
    {
        itemName[menuIndex] = argument[1];
        itemIndex[menuIndex] = argument[2];
        
        if (!is_array(argument[3]))
        {
            var _values = false;
            
            for (var i = 3; i < argument_count; i++)
                _values[i - 3] = argument[i];
            
            itemValues[menuIndex] = _values;
        }
        else
        {
            itemValues[menuIndex] = argument[3];
        }
        
        itemSelectable[menuIndex] = true;
    }
    
    if (argument[0] == TYPE_DUAL_KEY || argument[0] == TYPE_DUAL_JOY || argument[0] == TYPE_DUAL_DETECT)
    {
        itemName[menuIndex] = argument[1];
        itemIndex[menuIndex] = argument[2];
        var _values = false;
        
        for (var i = 3; i < argument_count; i++)
            _values[i - 3] = argument[i];
        
        itemValues[menuIndex] = _values;
        itemSelectable[menuIndex] = true;
    }
    
    if (argument[0] == TYPE_DUAL_INT || argument[0] == TYPE_METER)
    {
        itemName[menuIndex] = argument[1];
        itemIndex[menuIndex] = argument[2];
        var _values = false;
        var _min = argument[3];
        var _max = argument[4];
        var i = 0;
        
        for (var n = _min; n <= _max; n++)
        {
            _values[i] = n;
            i++;
        }
        
        if (!is_undefined(argument[5]))
            _values[i - 1] = argument[5];
        
        itemValues[menuIndex] = _values;
        itemSelectable[menuIndex] = true;
    }
    
    if (argument[0] == TYPE_PLAYER)
    {
        itemName[menuIndex] = argument[1];
        itemIndex[menuIndex] = argument[2];
        itemSelectable[menuIndex] = true;
    }
    
    if (argument[0] == TYPE_INFO_HEADER || argument[0] == TYPE_INFO_CONTENT)
    {
        itemName[menuIndex] = argument[1];
        itemSelectable[menuIndex] = false;
    }
    
    menuIndex++;
    menuSelBot++;
    return menuSelBot;
}
