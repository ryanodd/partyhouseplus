function scr38_SaveGame(arg0)
{
    if (arg0 == 0 || arg0 == 99)
    {
        with (o38_Mas)
        {
            trace("38 LEVEL", global.g38_level);
            var _furthestLevel = 0;
            
            if (global.g38_level >= 100)
                _furthestLevel = 1;
            else if (global.g38_level < 2)
                _furthestLevel = 1;
            else if (global.g38_level < 6)
                _furthestLevel = 2;
            else if (global.g38_level < 12)
                _furthestLevel = 3;
            else
                _furthestLevel = 4;
            
            if (_furthestLevel > global.g38_furthestLevel)
                global.g38_furthestLevel = _furthestLevel;
            
            scrWriteReal("furthestLevel", global.g38_furthestLevel);
            var _numScrolls = global.g38_item[ITEM_SCROLL];
            
            if (_numScrolls > global.g38_mostScrolls)
                global.g38_mostScrolls = _numScrolls;
            
            scrWriteReal("mostScrolls", global.g38_mostScrolls);
            scrSetRecord(false, global.g38_furthestLevel);
            scrSetRecord(true, global.g38_mostScrolls);
            var _gearNum = 0;
            
            for (var i = 0; i < 40; i++)
            {
                if (global.g38_itemBought[i] > 0)
                    _gearNum += 1;
                
                scrWriteReal("itemBought" + string(i), global.g38_itemBought[i]);
            }
            
            scrSetDetail(1, _gearNum);
            scrSetGoal(global.GOLD_WIN, -1);
            scrSetGoal(global.CHERRY_WIN, -1);
            scrSetGoal(global.GARDEN_WIN, -1);
            return false;
        }
    }
    else if (arg0 == 1)
    {
        with (o38_Mas)
        {
            global.g38_furthestLevel = scrReadReal("furthestLevel", 0);
            global.g38_mostScrolls = scrReadReal("mostScrolls", 0);
            
            for (var i = 0; i < 40; i++)
                global.g38_itemBought[i] = scrReadReal("itemBought" + string(i), 0);
        }
    }
    
    return false;
}
