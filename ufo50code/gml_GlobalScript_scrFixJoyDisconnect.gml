function scrFixJoyDisconnect()
{
    var _statusChange = false;
    var _currPadCount = 0;
    var gp_num = gamepad_get_device_count();
    
    for (var i = 0; i < gp_num; i++)
    {
        if (gamepad_is_connected(i))
            _currPadCount++;
    }
    
    if (_currPadCount != padCount)
    {
        padCount = _currPadCount;
        _statusChange = true;
    }
    
    if (_statusChange)
    {
        var _slotList = array_create(0);
        var n = 0;
        gp_num = gamepad_get_device_count();
        
        for (var i = 0; i < gp_num; i++)
        {
            if (gamepad_is_connected(i))
            {
                _slotList[n] = i;
                n++;
            }
        }
        
        if (array_length(_slotList) == 1)
        {
            global.joySlot[0] = _slotList[0];
            global.joySlot[1] = -1;
        }
        else if (array_length(_slotList) >= 2)
        {
            for (var p = 0; p <= 1; p++)
            {
                if (!gamepad_is_connected(global.joySlot[p]))
                {
                    for (var i = 0; i < array_length(_slotList); i++)
                    {
                        if (gamepad_is_connected(_slotList[i]) && _slotList[i] != global.joySlot[!p])
                            global.joySlot[p] = _slotList[i];
                    }
                }
            }
        }
        
        if (global.joySlot[0] == global.joySlot[1])
            global.joySlot[1] = -1;
    }
}
