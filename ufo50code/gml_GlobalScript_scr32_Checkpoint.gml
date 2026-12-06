function scr32_Checkpoint(arg0)
{
    var _firstCheckpoint = arg0;
    
    with (o32_CPoint)
        active = 0;
    
    if (!_firstCheckpoint)
        active = 3;
    
    with (o32_Mas)
    {
        if (!ds_exists(ds_delivery_log, ds_type_list))
            return false;
        
        if (!ds_exists(ds_checkpoint_distance, ds_type_grid))
            return false;
        
        ds_list_add(ds_delivery_log, checkpointActive);
        
        if (ds_list_size(ds_delivery_log) > 4)
            ds_list_delete(ds_delivery_log, 0);
        
        var _validCheckpointCount = 0;
        
        for (var i = 1; i < CHECKPOINT_COUNT; i++)
        {
            if (i == checkpointActive)
                continue;
            
            var _distanceToOther = ds_grid_get(ds_checkpoint_distance, checkpointActive, i);
            var _withinRange = _distanceToOther >= checkpointRadiusMin && _distanceToOther < checkpointRadiusMax;
            var _recentlyDeliveredHere = ds_list_find_index(ds_delivery_log, i);
            
            if (_withinRange && !_recentlyDeliveredHere)
            {
                _validCheckpointList[_validCheckpointCount] = i;
                _validCheckpointCount++;
            }
        }
        
        if (_validCheckpointCount == 0)
        {
            _validCheckpointList[0] = scrIRandomRange(1, CHECKPOINT_COUNT - 1);
            _validCheckpointCount = 1;
        }
        
        var _checkpointPrevious = checkpointActive;
        var _safety = 0;
        
        while (checkpointActive == _checkpointPrevious)
        {
            checkpointActive = _validCheckpointList[scrIRandom(_validCheckpointCount - 1)];
            
            if (_safety++ >= 100)
                break;
        }
        
        with (checkpointID[checkpointActive])
            active = 1;
        
        checkpointActiveName1 = checkpointName[checkpointActive][0];
        checkpointActiveName2 = checkpointName[checkpointActive][1];
        
        if (!_firstCheckpoint)
        {
            checkpointRadiusMax += 256;
            checkpointRadiusMin += 128;
            checkpointRadiusMax = min(checkpointRadiusMax, 7680);
            checkpointRadiusMin = min(checkpointRadiusMin, 1920);
        }
        
        tPointer = 150;
    }
}
