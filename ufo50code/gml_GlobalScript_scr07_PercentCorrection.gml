function scr07_PercentCorrection()
{
    var i = 0;
    var j = ds_list_size(upgradeCollected);
    
    while (i < j)
    {
        j = ds_list_size(upgradeCollected);
        
        if (j <= 1)
        {
            trace("No excess items in list");
            break;
        }
        
        var _currentCheck = ds_list_find_value(upgradeCollected, i);
        trace($"Checking for duplicates of {i} (Item at {_currentCheck})");
        var k = j - 1;
        
        while (k > i)
        {
            var _doubleCheck = ds_list_find_value(upgradeCollected, k);
            
            if (_currentCheck[0] == _doubleCheck[0] && _currentCheck[1] == _doubleCheck[1])
            {
                trace($"Duplicate of {i} ({_currentCheck}) found at {k} ({_doubleCheck})! Deleting...");
                ds_list_delete(upgradeCollected, k);
            }
            
            k--;
        }
        
        i++;
    }
    
    for (var _i = 0; _i < 50; _i++)
    {
        scrWriteReal("collectListX" + string(_i), -1);
        scrWriteReal("collectListY" + string(_i), -1);
    }
    
    hpMax = 75;
    shields = 0;
    i = 0;
    j = ds_list_size(upgradeCollected);
    
    while (i < j)
    {
        var _pos = ds_list_find_value(upgradeCollected, i);
        scrWriteReal("collectListX" + string(i), _pos[0]);
        scrWriteReal("collectListY" + string(i), _pos[1]);
        
        if ((_pos[0] == 272 && _pos[1] == 2288) || (_pos[0] == 1088 && _pos[1] == 1856) || (_pos[0] == 48 && _pos[1] == 416) || (_pos[0] == 1208 && _pos[1] == 1304) || (_pos[0] == 3776 && _pos[1] == 1392) || (_pos[0] == 864 && _pos[1] == 2016) || (_pos[0] == 3328 && _pos[1] == 688) || (_pos[0] == 304 && _pos[1] == 1840) || (_pos[0] == 2488 && _pos[1] == 1024) || (_pos[0] == 3384 && _pos[1] == 1080) || (_pos[0] == 192 && _pos[1] == 176) || (_pos[0] == 1048 && _pos[1] == 712) || (_pos[0] == 832 && _pos[1] == 928) || (_pos[0] == 2880 && _pos[1] == 1504) || (_pos[0] == 2232 && _pos[1] == 1712) || (_pos[0] == 3640 && _pos[1] == 1872) || (_pos[0] == 3504 && _pos[1] == 464) || (_pos[0] == 3504 && _pos[1] == 1968) || (_pos[0] == 1848 && _pos[1] == 544) || (_pos[0] == 320 && _pos[1] == 928) || (_pos[0] == 1072 && _pos[1] == 736) || (_pos[0] == 48 && _pos[1] == 1488) || (_pos[0] == 432 && _pos[1] == 1904) || (_pos[0] == 336 && _pos[1] == 1744) || (_pos[0] == 1456 && _pos[1] == 400))
        {
            hpMax += 5;
            shields += 1;
            trace($"Shield item at {_pos} found! Hp now {hpMax}");
        }
        
        i++;
    }
    
    hp = hpMax;
}
