for (var p = 1; p <= 2; p++)
{
    scrShuffle(unitPool[p]);
    ds_list_clear(battleList[p]);
    var SPACING_COEFFICIENT = 7.5;
    var repeats = 0;
    var searchRange = 2 * SPACING_COEFFICIENT;
    var index = 0;
    
    while (index < ds_list_size(unitPool[p]))
    {
        repeats++;
        
        if (repeats >= 40)
            searchRange = 3 * SPACING_COEFFICIENT;
        
        if (repeats >= 80)
            searchRange = 4 * SPACING_COEFFICIENT;
        
        if (repeats >= 160)
            searchRange = 5 * SPACING_COEFFICIENT;
        
        if (repeats >= 200)
            break;
        
        var spawnX, spawnY;
        
        if (p == 1)
        {
            var leftPad = LEVEL_BORDER + 32;
            var topPad = LEVEL_BORDER + 32;
            var _xRange = min(16 * searchRange, LEVEL_WIDTH * ATOM_WIDTH);
            var _yRange = min(16 * searchRange, LEVEL_HEIGHT * ATOM_HEIGHT);
            spawnX = scrIRandomRange(leftPad, leftPad + _xRange);
            spawnY = scrIRandomRange(topPad, topPad + _yRange);
        }
        else
        {
            var rightPad = ((LEVEL_WIDTH * ATOM_WIDTH) + LEVEL_BORDER) - 32;
            var bottomPad = ((LEVEL_HEIGHT * ATOM_HEIGHT) + LEVEL_BORDER) - 32;
            var _xRange = min(16 * searchRange, LEVEL_WIDTH * ATOM_WIDTH);
            var _yRange = min(16 * searchRange, LEVEL_HEIGHT * ATOM_HEIGHT);
            spawnX = scrIRandomRange(rightPad - _xRange, rightPad);
            spawnY = scrIRandomRange(bottomPad - _yRange, bottomPad);
        }
        
        var unitType = ds_list_find_value(unitPool[p], index);
        var checkRadius = (unitList[unitType].size / 2) + 8;
        var blocker = collision_circle(spawnX, spawnY, checkRadius, o33__Unit, true, false);
        
        if (instance_exists(blocker))
            continue;
        
        if (repeats < 120)
        {
            blocker = collision_circle(spawnX, spawnY, checkRadius, o33___Wall, true, false);
            
            if (!instance_exists(blocker))
                blocker = collision_circle(spawnX, spawnY, checkRadius, o33___Ball, true, false);
            
            if (!instance_exists(blocker))
                blocker = collision_circle(spawnX, spawnY, checkRadius, o33__Environment, true, false);
            
            if (instance_exists(blocker))
                continue;
        }
        else if (repeats >= 120)
        {
            repeat (4)
            {
                blocker = collision_circle(spawnX, spawnY, checkRadius, o33__CircleObstacle, true, false);
                
                if (instance_exists(blocker))
                    instance_destroy(blocker);
                
                blocker = collision_circle(spawnX, spawnY, checkRadius, o33__Environment, true, false);
                
                with (blocker)
                {
                    with (o33___Wall)
                    {
                        if (owner == other.id)
                            instance_destroy();
                    }
                    
                    instance_destroy();
                }
            }
            
            blocker = collision_circle(spawnX, spawnY, checkRadius, o33___Wall, true, false);
            
            if (!instance_exists(blocker))
                blocker = collision_circle(spawnX, spawnY, checkRadius, o33___Ball, true, false);
            
            if (!instance_exists(blocker))
                blocker = collision_circle(spawnX, spawnY, checkRadius, o33__Environment, true, false);
            
            if (instance_exists(blocker))
                continue;
        }
        
        var newUnit = scr33_CreateUnit(unitType, p, spawnX, spawnY);
        
        if (upgrades[p][UP_SANDMOVE])
        {
            with (newUnit)
                sandSafe = true;
        }
        
        if (upgrades[p][UP_MEDICINE])
        {
            with (newUnit)
                hp++;
        }
        
        ds_list_add(battleList[p], newUnit);
        index++;
    }
}

for (var p = 1; p <= 2; p++)
{
    var tempList = ds_list_create();
    ds_list_copy(tempList, battleList[p]);
    ds_list_clear(battleList[p]);
    var i = ds_list_size(tempList) - 1;
    
    while (i >= 0)
    {
        ds_list_add(battleList[p], ds_list_find_value(tempList, i));
        i--;
    }
    
    ds_list_destroy(tempList);
}

with (o33__Unit)
{
    var centX = room_width / 2;
    var centY = room_height / 2;
    prevAimAngle = point_direction(x + radius, y + radius, centX, centY);
}

futureState = STATE_PLAY;
