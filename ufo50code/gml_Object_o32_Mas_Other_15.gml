if (!instance_exists(player))
    exit;

if (!ds_exists(ds_region_spawner, ds_type_grid))
    exit;

if (!ds_exists(ds_region_slimeshade, ds_type_grid))
    exit;

var _REGION_RANGE = 16;
var _REGION_SIZE = 320;
var _playerRow = player.x div _REGION_SIZE;
var _playerColumn = player.y div _REGION_SIZE;
var _regionSample = (_playerColumn * _REGION_RANGE) + _playerRow;

if (currRegion == _regionSample)
    exit;

_regionPrevious = currRegion;
currRegion = _regionSample;
var _currRow = currRegion % _REGION_RANGE;
var _currColumn = currRegion div _REGION_RANGE;

for (var i = 0; i < activeSpawnerCount; i++)
{
    with (activeSpawner[i])
        bufferedDeactivation = true;
}

var _nSpawner = 0;
var _nSlimeshade = 0;

for (var i = -1; i < 2; i++)
{
    for (var j = -1; j < 2; j++)
    {
        var _row = _currRow + i;
        var _column = _currColumn + j;
        
        if (_row < 0)
            _row += _REGION_RANGE;
        
        _row = _row % _REGION_RANGE;
        
        if (_column < 0)
            _column += _REGION_RANGE;
        
        _column = _column % _REGION_RANGE;
        var _region = (_column * _REGION_RANGE) + _row;
        var _spawnerCount = regionSpawnerCount[_region];
        
        for (var k = 0; k < _spawnerCount; k++)
        {
            var _spawner = ds_grid_get(ds_region_spawner, _region, k);
            activeSpawner[_nSpawner] = _spawner;
            _nSpawner++;
        }
        
        var _slimeShadeCount = regionSlimeshadeCount[_region];
        
        for (var k = 0; k < _slimeShadeCount; k++)
        {
            var _slimeShade = ds_grid_get(ds_region_slimeshade, _region, k);
            
            with (o32_SlimeDrawer)
            {
                var _duplicate = false;
                
                for (var l = 0; l < _nSlimeshade; l++)
                {
                    if (slimeShade[l] == _slimeShade)
                    {
                        _duplicate = true;
                        break;
                    }
                }
                
                if (!_duplicate)
                {
                    slimeShade[_nSlimeshade] = _slimeShade;
                    _nSlimeshade++;
                }
            }
        }
    }
}

for (var i = 0; i < _nSpawner; i++)
{
    with (activeSpawner[i])
    {
        bufferedDeactivation = false;
        
        if (!active)
            event_user(0);
    }
}

activeSpawnerCount = _nSpawner;

with (o32_SlimeDrawer)
    activeSlimeshadeCount = _nSlimeshade;
