function scr07_CalculateCompletionPercentage()
{
    var _visitCount = 0;
    
    for (var _i = 0; _i < 128; _i++)
    {
        if (o07__Game.areaVisited[_i])
            _visitCount++;
    }
    
    var _percentItems = floor((ds_list_size(o07__Game.upgradeCollected) / global.g07_totalCollectibleCount) * 100);
    var _percentMap = floor((_visitCount / global.g07_totalRoomCount) * 100);
    return [_percentItems, _percentMap, floor(mean(_percentItems, _percentMap))];
}
