function scrGetJoyCount()
{
    var padCount = 0;
    var gp_num = gamepad_get_device_count();
    
    for (var i = 0; i < gp_num; i++)
    {
        if (gamepad_is_connected(i))
            padCount++;
    }
    
    return padCount;
}
