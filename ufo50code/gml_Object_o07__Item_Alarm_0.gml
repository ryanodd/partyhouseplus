var _collected = false;
var _id = id;

with (o07__Game)
{
    for (var _i = 0; _i < ds_list_size(upgradeCollected); _i++)
    {
        var _poscheck = ds_list_find_value(upgradeCollected, _i);
        
        if ((_poscheck[0] == other.x && _poscheck[1] == other.y) || global.cheatID == 1)
        {
            _collected = true;
            
            with (_id)
                instance_destroy();
            
            break;
        }
    }
}
