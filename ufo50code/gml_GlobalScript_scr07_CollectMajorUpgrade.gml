function scr07_CollectMajorUpgrade(arg0, arg1)
{
    var _x = arg0.x;
    var _y = arg0.y;
    skipFrame = true;
    imgFreeze = image_index;
    
    with (arg0)
        instance_destroy();
    
    with (o07__Game)
    {
        var _pos;
        _pos[0] = _x;
        _pos[1] = _y;
        _pos[2] = room;
        var _doAdd = true;
        
        for (var i = 0; i < ds_list_size(upgradeCollected); i++)
        {
            if (@@array_get@@(ds_list_find_value(upgradeCollected, i), 0) == _pos[0] && @@array_get@@(ds_list_find_value(upgradeCollected, i), 1) == _pos[1])
            {
                _doAdd = false;
                break;
            }
        }
        
        if (_doAdd)
            ds_list_add(upgradeCollected, _pos);
        
        repeat (64)
        {
            if (!position_meeting(_x, _y + 16, obj_floor))
                _y++;
            else
                break;
        }
        
        savePosX = _x + 8;
        savePosY = _y + 1;
        savePosFlip = false;
    }
    
    with (o07_Player)
    {
        respawnPosX = _x;
        respawnPosY = _y;
    }
    
    saveAtStation = false;
    scrSaveGame(0);
}
