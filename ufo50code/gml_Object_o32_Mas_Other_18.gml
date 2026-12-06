ROAD_COUNT = instance_number(o32_dRoad);
CHECKPOINT_COUNT = instance_number(o32_CPoint);
SPAWNER_COUNT = instance_number(o32__Spawner);
SLIMESHADE_COUNT = instance_number(o32_dWaterWayShade);
ds_region_spawner = ds_grid_create(REGION_COUNT, 16);
ds_region_slimeshade = ds_grid_create(REGION_COUNT, 16);
ds_checkpoint_distance = ds_grid_create(CHECKPOINT_COUNT, CHECKPOINT_COUNT);

for (var i = 0; i < REGION_COUNT; i++)
{
    regionSpawnerCount[i] = 0;
    regionSlimeshadeCount[i] = 0;
}

for (var i = 0; i < SPAWNER_COUNT; i++)
{
    var _spawnerCheck = instance_find(o32__Spawner, i);
    var _row = _spawnerCheck.x div 320;
    var _column = _spawnerCheck.y div 320;
    var _regionStart = (_column * 16) + _row;
    var columnSkip = 0;
    
    for (var _region = _regionStart; _region < REGION_COUNT; _region++)
    {
        var _x1 = (_region % 16) * 320;
        var _y1 = (_region div 16) * 320;
        var _x2 = _x1 + 320;
        var _y2 = _y1 + 320;
        
        if (collision_rectangle(_x1, _y1, _x2, _y2, _spawnerCheck, false, false))
        {
            ds_grid_set(ds_region_spawner, _region, regionSpawnerCount[_region], _spawnerCheck);
            regionSpawnerCount[_region]++;
        }
        else
        {
            if ((_region % 16) == _row)
                break;
            
            columnSkip++;
            _region = (((_column + columnSkip) * 16) + _row) - 1;
        }
    }
}

for (var i = 0; i < SLIMESHADE_COUNT; i++)
{
    var _shadeCheck = instance_find(o32_dWaterWayShade, i);
    var _row = _shadeCheck.x div 320;
    var _column = _shadeCheck.y div 320;
    var _regionStart = (_column * 16) + _row;
    var columnSkip = 0;
    
    for (var _region = _regionStart; _region < REGION_COUNT; _region++)
    {
        var _x1 = (_region % 16) * 320;
        var _y1 = (_region div 16) * 320;
        var _x2 = _x1 + 320;
        var _y2 = _y1 + 320;
        
        if (collision_rectangle(_x1, _y1, _x2, _y2, _shadeCheck, false, false))
        {
            ds_grid_set(ds_region_slimeshade, _region, regionSlimeshadeCount[_region], _shadeCheck);
            regionSlimeshadeCount[_region]++;
        }
        else
        {
            if ((_region % 16) == _row)
                break;
            
            columnSkip++;
            _region = (((_column + columnSkip) * 16) + _row) - 1;
        }
    }
}

var _maxSpawner = 0;
var _maxSlimeshade = 0;

for (var i = 0; i < REGION_COUNT; i++)
{
    _maxSpawner = max(_maxSpawner, regionSpawnerCount[i], _maxSpawner);
    _maxSlimeshade = max(_maxSlimeshade, regionSlimeshadeCount[i], _maxSlimeshade);
}

ds_grid_resize(ds_region_spawner, REGION_COUNT, _maxSpawner);
ds_grid_resize(ds_region_slimeshade, REGION_COUNT, _maxSlimeshade);

for (var i = 0; i < CHECKPOINT_COUNT; i++)
{
    var _checkpointA = instance_find(o32_CPoint, i);
    var _numA = _checkpointA.num;
    checkpointID[_numA] = _checkpointA;
    
    for (var j = 0; j < CHECKPOINT_COUNT; j++)
    {
        var _checkpointB = instance_find(o32_CPoint, j);
        var _numB = _checkpointB.num;
        var _x1 = _checkpointA.x + 16;
        var _y1 = _checkpointA.y + 16;
        var _x2 = _x1 + scr32_DeltaWrap(_x1, _checkpointB.x + 16);
        var _y2 = _y1 + scr32_DeltaWrap(_y1, _checkpointB.y + 16);
        var _distance = floor(point_distance(_x1, _y1, _x2, _y2));
        ds_grid_set(ds_checkpoint_distance, _numA, _numB, _distance);
    }
}
