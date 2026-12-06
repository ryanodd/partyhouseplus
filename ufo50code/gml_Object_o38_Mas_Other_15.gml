var _currBiome = floor(global.g38_level * 0.5);
var _areaSize, _openness, _subroomChance, _turnChance;

switch (_currBiome)
{
    case BIOME_BURROWS:
        if (global.g38_level == 0)
        {
            _areaSize = 60;
            _openness = 1000;
            _turnChance = scrChoose(3, 4);
            _subroomChance = 20;
        }
        else
        {
            _areaSize = 80;
            _openness = 1800;
            _turnChance = scrChoose(3, 4);
            _subroomChance = 20;
        }
        
        break;
    
    case BIOME_MOIRE_WOODS:
        _areaSize = 70;
        _openness = 1000;
        _turnChance = 11;
        _subroomChance = 40;
        break;
    
    case BIOME_THE_RINK:
        _areaSize = 80;
        _openness = 1600;
        _turnChance = 7;
        _subroomChance = 10;
        break;
    
    case BIOME_VAALPOLIS:
        _areaSize = 85;
        _openness = 1400;
        _turnChance = 5;
        _subroomChance = 20;
        break;
    
    case BIOME_GUT:
        _areaSize = 90;
        _openness = 1400;
        _turnChance = 6;
        _subroomChance = 15;
        break;
    
    case BIOME_TEMPLE_GROUNDS:
        _areaSize = 65;
        _openness = 1200;
        _turnChance = 12;
        _subroomChance = 50;
        break;
    
    case BIOME_CREPELIA:
        _areaSize = 85;
        _openness = 2200;
        _turnChance = 4;
        _subroomChance = 20;
        break;
}

var lvCount = 0;
var lvDir = 0;
var lvX = floor(_areaSize * 0.5);
var lvY = lvX;
var lvRand1 = 0;
var lvRand2 = 0;
var _playerSpawned = false;
lvMap = ds_grid_create(_areaSize, _areaSize);
ds_grid_clear(lvMap, TILE_VOID);
var _opennessHalf = floor(_openness * 0.5);

while (lvCount < _openness)
{
    if (!_playerSpawned && lvCount > _opennessHalf && !(ds_grid_value_exists(lvMap, lvX - 1, lvY - 3, lvX + 2, lvY + 2, TILE_LADDER) || ds_grid_value_exists(lvMap, lvX - 1, lvY - 3, lvX + 2, lvY + 2, TILE_SOLID_WITH_LADDER) || ds_grid_value_exists(lvMap, lvX - 1, lvY - 3, lvX + 2, lvY + 2, TILE_SOLID_HALF_WITH_LADDER)))
    {
        ds_grid_set_region(lvMap, lvX - 1, lvY - 2, lvX + 2, lvY + 2, TILE_OPEN_FREE);
        ds_grid_set(lvMap, lvX, lvY, TILE_STAGE_START);
        ds_grid_set(lvMap, lvX, lvY - 1, TILE_SOLID_NON_DESTRUCTIBLE);
        ds_grid_set(lvMap, lvX, lvY + 1, TILE_SOLID_NON_DESTRUCTIBLE);
        ds_grid_set(lvMap, lvX + 1, lvY, TILE_STAGE_START_UFO);
        ds_grid_set(lvMap, lvX + 1, lvY + 1, TILE_SOLID_NON_DESTRUCTIBLE);
        lvCount += 20;
        _playerSpawned = true;
    }
    else if (ds_grid_get(lvMap, lvX, lvY) == TILE_VOID)
    {
        if (scrIRandom(lvRand1) != 0)
        {
            ds_grid_set(lvMap, lvX, lvY, TILE_OPEN_FREE);
            lvCount++;
            lvRand1--;
        }
        else
        {
            lvRand1 = _subroomChance;
            var _subroomRand = scrIRandom(12);
            
            if (_subroomRand < 12)
            {
                var _squareWidth;
                
                if (_subroomRand < 6)
                    _squareWidth = 4;
                else if (_subroomRand < 9)
                    _squareWidth = 6;
                else
                    _squareWidth = 8;
                
                var _offset = 1 - (_squareWidth * 0.5);
                
                for (var i = 0; i < _squareWidth; i++)
                {
                    for (var j = 0; j < _squareWidth; j++)
                    {
                        var _x = lvX + i + _offset;
                        var _y = lvY + j + _offset;
                        
                        if (ds_grid_get(lvMap, _x, _y) != TILE_VOID)
                            continue;
                        
                        ds_grid_set(lvMap, _x, _y, TILE_OPEN_FREE);
                        lvCount++;
                    }
                }
            }
            else if (!ds_grid_value_exists(lvMap, lvX - 4, lvY - 4, lvX + 4, lvY + 4, TILE_SOLID_WITH_LADDER) && !ds_grid_value_exists(lvMap, lvX - 4, lvY - 4, lvX + 4, lvY + 4, TILE_SOLID_HALF_WITH_LADDER) && !ds_grid_value_exists(lvMap, lvX - 4, lvY - 4, lvX + 4, lvY + 4, TILE_SOLID_NON_DESTRUCTIBLE))
            {
                ds_grid_set_region(lvMap, lvX - 3, lvY - 3, lvX + 3, lvY + 3, TILE_OPEN_FREE);
                var _subSet = _currBiome * 4;
                var _subRoom = subLvB[_subSet + scrIRandom(3)];
                var _mirrored = scrChoose(-1, 1);
                var _stringPosition = 1;
                
                for (var i = -2; i < 3; i++)
                {
                    for (var j = -2; j < 3; j++)
                    {
                        var _char = string_char_at(_subRoom, _stringPosition);
                        _stringPosition++;
                        var _tile;
                        
                        if (_char == "X")
                            _tile = TILE_SOLID_NON_DESTRUCTIBLE;
                        else if (_char == "-")
                            _tile = TILE_OPEN_FREE;
                        else if (_char == "i")
                            _tile = TILE_LADDER;
                        else if (_char == "t")
                            _tile = TILE_SOLID_HALF_WITH_LADDER;
                        else if (_char == "T")
                            _tile = TILE_SOLID_WITH_LADDER;
                        
                        var _x = lvX + (j * _mirrored);
                        var _y = lvY + i;
                        ds_grid_set(lvMap, _x, _y, _tile);
                        lvCount++;
                    }
                }
            }
        }
    }
    
    if (scrIRandom(lvRand2) != 0)
    {
        lvRand2--;
    }
    else
    {
        lvDir = scrIRandom(3);
        lvRand2 = _turnChance;
    }
    
    var _lvXPrev = lvX;
    var _lvYPrev = lvY;
    
    if (lvDir == 0)
        lvX++;
    else if (lvDir == 1)
        lvY--;
    else if (lvDir == 2)
        lvX--;
    else if (lvDir == 3)
        lvY++;
    
    var _margin = 8;
    
    if (lvX < _margin || lvX >= (_areaSize - _margin) || lvY < _margin || lvY >= (_areaSize - _margin))
    {
        lvX = _lvXPrev;
        lvY = _lvYPrev;
        lvDir = (lvDir + 2) % 4;
    }
}

if (!_playerSpawned)
{
    room_restart();
    exit;
}

var _indent = 2;

for (var i = _indent; i < (_areaSize - _indent); i++)
{
    for (var j = _indent; j < (_areaSize - _indent); j++)
    {
        if (!isOpen(ds_grid_get(lvMap, i, j)))
            continue;
        
        if (ds_grid_get(lvMap, i + 1, j) == TILE_VOID)
            ds_grid_set(lvMap, i + 1, j, TILE_SOLID);
        
        if (ds_grid_get(lvMap, i, j - 1) == TILE_VOID)
            ds_grid_set(lvMap, i, j - 1, TILE_SOLID);
        
        if (ds_grid_get(lvMap, i - 1, j) == TILE_VOID)
            ds_grid_set(lvMap, i - 1, j, TILE_SOLID);
        
        if (ds_grid_get(lvMap, i, j + 1) == TILE_VOID)
            ds_grid_set(lvMap, i, j + 1, TILE_SOLID);
    }
}

var _areaWidth = _areaSize;
var _areaHeight = _areaSize;
_areaSize = -1;
var tile_offset = 0;

while (ds_grid_get_max(lvMap, 0, 2 + tile_offset, _areaWidth - 1, 2 + tile_offset) == 0)
    tile_offset++;

for (var i = 0; i < _areaWidth; i++)
{
    for (var j = 0; j < (_areaHeight - tile_offset); j++)
        ds_grid_set(lvMap, i, j, ds_grid_get(lvMap, i, j + tile_offset));
}

_areaHeight -= tile_offset;
ds_grid_resize(lvMap, _areaWidth, _areaHeight);
tile_offset = 0;

while (ds_grid_get_max(lvMap, 2 + tile_offset, 0, 2 + tile_offset, _areaHeight - 1) == 0)
    tile_offset++;

for (var i = 0; i < (_areaWidth - tile_offset); i++)
{
    for (var j = 0; j < _areaHeight; j++)
        ds_grid_set(lvMap, i, j, ds_grid_get(lvMap, i + tile_offset, j));
}

_areaWidth -= tile_offset;
ds_grid_resize(lvMap, _areaWidth, _areaHeight);

while (ds_grid_get_sum(lvMap, _areaWidth - 3, 0, _areaWidth - 3, _areaHeight - 1) == 0)
    _areaWidth--;

while (ds_grid_get_sum(lvMap, 0, _areaHeight - 3, _areaWidth - 1, _areaHeight - 3) == 0)
    _areaHeight--;

ds_grid_resize(lvMap, _areaWidth, _areaHeight);
overworldWidth = ds_grid_width(lvMap);
overworldHeight = ds_grid_height(lvMap);
_indent = 1;

for (var i = _indent; i < (_areaWidth - _indent); i++)
{
    for (var j = _indent; j < (_areaHeight - _indent); j++)
    {
        var _tile = ds_grid_get(lvMap, i, j);
        
        if (_tile == TILE_SOLID_NON_DESTRUCTIBLE)
        {
            ds_grid_set(lvMap, i, j, TILE_SOLID);
        }
        else if (_tile == TILE_STAGE_START)
        {
            ds_grid_set(lvMap, i, j - 1, TILE_SOLID_HALF);
        }
        else if (_tile != TILE_OPEN_FREE)
        {
        }
        else
        {
            var _adjacentTiles = 0;
            var _tileOnRight = ds_grid_get(lvMap, i + 1, j);
            var _tileAbove = ds_grid_get(lvMap, i, j - 1);
            var _tileOnLeft = ds_grid_get(lvMap, i - 1, j);
            var _tileBelow = ds_grid_get(lvMap, i, j + 1);
            
            if (!isOpen(_tileOnRight))
                _adjacentTiles++;
            
            if (!isOpen(_tileAbove))
                _adjacentTiles++;
            
            if (!isOpen(_tileOnLeft))
                _adjacentTiles++;
            
            if (!isOpen(_tileBelow))
                _adjacentTiles++;
            
            if (_adjacentTiles == 0)
            {
            }
            else
            {
                if (_adjacentTiles == 1)
                {
                    if (!isOpen(_tileBelow))
                    {
                        if (!isOpen(ds_grid_get(lvMap, i - 1, j - 1)) || !isOpen(ds_grid_get(lvMap, i + 1, j - 1)))
                        {
                            ds_grid_set(lvMap, i, j, TILE_CORRIDOR_JUNCTION);
                            corridorCount++;
                        }
                        else
                        {
                            ds_grid_set(lvMap, i, j, TILE_OPEN_ALIGN_S);
                        }
                        
                        continue;
                    }
                    
                    if (!isOpen(_tileAbove))
                    {
                        if (!isOpen(ds_grid_get(lvMap, i - 1, j + 1)) || !isOpen(ds_grid_get(lvMap, i + 1, j + 1)))
                        {
                            ds_grid_set(lvMap, i, j, TILE_CORRIDOR_JUNCTION);
                            corridorCount++;
                        }
                        else
                        {
                            ds_grid_set(lvMap, i, j, TILE_OPEN_ALIGN_N);
                        }
                        
                        ds_grid_set(lvMap, i, j - 1, TILE_SOLID_HALF);
                        continue;
                    }
                    
                    if (!isOpen(_tileOnLeft))
                    {
                        if (isOpen(ds_grid_get(lvMap, i - 1, j + 1)))
                        {
                            ds_grid_set(lvMap, i, j, TILE_OPEN_VERT_WALL_END_S);
                        }
                        else if (!isOpen(ds_grid_get(lvMap, i + 1, j - 1)) || !isOpen(ds_grid_get(lvMap, i + 1, j + 1)))
                        {
                            ds_grid_set(lvMap, i, j, TILE_CORRIDOR_JUNCTION);
                            corridorCount++;
                        }
                        else
                        {
                            ds_grid_set(lvMap, i, j, TILE_OPEN_ALIGN_W);
                            wallTreatPos++;
                        }
                        
                        continue;
                    }
                    
                    if (!isOpen(_tileOnRight))
                    {
                        if (isOpen(ds_grid_get(lvMap, i + 1, j + 1)))
                        {
                            ds_grid_set(lvMap, i, j, TILE_OPEN_VERT_WALL_END_S);
                        }
                        else if (!isOpen(ds_grid_get(lvMap, i - 1, j - 1)) || !isOpen(ds_grid_get(lvMap, i - 1, j + 1)))
                        {
                            ds_grid_set(lvMap, i, j, TILE_CORRIDOR_JUNCTION);
                            corridorCount++;
                        }
                        else
                        {
                            ds_grid_set(lvMap, i, j, TILE_OPEN_ALIGN_E);
                            wallTreatPos++;
                        }
                        
                        continue;
                    }
                }
                
                if (_adjacentTiles == 2)
                {
                    if (!isOpen(_tileAbove) && !isOpen(_tileBelow))
                    {
                        ds_grid_set(lvMap, i, j, TILE_CORRIDOR_HORI);
                        ds_grid_set(lvMap, i, j - 1, TILE_SOLID_HALF);
                        corridorCount++;
                        corridorCountH++;
                        
                        if (j < 8 || scrIRandom(6) != 0 || ds_grid_value_exists(lvMap, i, j - 8, i + 1, j, TILE_STAGE_START) || ds_grid_value_exists(lvMap, i, j - 8, i + 1, j, TILE_STAGE_START_UFO) || !(ds_grid_value_exists(lvMap, i, j - 8, i, j - 3, TILE_OPEN_ALIGN_S) || ds_grid_value_exists(lvMap, i, j - 8, i, j - 3, TILE_CORRIDOR_HORI)))
                            continue;
                        
                        var _ladderHeight = 0;
                        var _ladderTile = _tile;
                        
                        while (_ladderTile != TILE_OPEN_ALIGN_S && _ladderTile != TILE_CORRIDOR_HORI && _ladderTile != TILE_LADDER && _ladderTile != TILE_SOLID_WITH_LADDER && _ladderTile != TILE_SOLID_HALF_WITH_LADDER)
                        {
                            if (!isOpen(_ladderTile))
                            {
                                if (_ladderTile == TILE_SOLID_HALF)
                                    ds_grid_set(lvMap, i, j - _ladderHeight, TILE_SOLID_HALF_WITH_LADDER);
                                else
                                    ds_grid_set(lvMap, i, j - _ladderHeight, TILE_SOLID_WITH_LADDER);
                            }
                            else
                            {
                                ds_grid_set(lvMap, i, j - _ladderHeight, TILE_LADDER);
                            }
                            
                            _ladderHeight++;
                            _ladderTile = ds_grid_get(lvMap, i, j - _ladderHeight);
                        }
                        
                        if (_ladderHeight < 5)
                            continue;
                        
                        var _pocketConstruct = false;
                        var _pocketSize = 1;
                        var _pocketSizeMax = scrChoose(3, 4, 5);
                        var _pocketDirection;
                        
                        if (i < 8)
                            _pocketDirection = 1;
                        else if (i >= (_areaWidth - 8))
                            _pocketDirection = -1;
                        else
                            _pocketDirection = scrChoose(-1, 1);
                        
                        var _jPocket = j - 3;
                        
                        while (_pocketSize < _pocketSizeMax)
                        {
                            var _iPocket = i + (_pocketSize * _pocketDirection);
                            var _max = ds_grid_get_max(lvMap, _iPocket, _jPocket - 1, _iPocket, _jPocket + 1);
                            
                            if (!(_max == TILE_VOID || _max == TILE_VOID_FILL || _max == TILE_SOLID))
                                break;
                            
                            _pocketConstruct = true;
                            ds_grid_set(lvMap, _iPocket, _jPocket - 1, TILE_SOLID_HALF);
                            ds_grid_set(lvMap, _iPocket, _jPocket, TILE_CORRIDOR_HORI);
                            ds_grid_set(lvMap, _iPocket, _jPocket + 1, TILE_SOLID);
                            _pocketSize++;
                        }
                        
                        if (!_pocketConstruct)
                            continue;
                        
                        if (ds_grid_get(lvMap, i, _jPocket - 1) != TILE_LADDER)
                            ds_grid_set(lvMap, i, _jPocket - 1, TILE_SOLID_HALF_WITH_LADDER);
                        
                        ds_grid_set(lvMap, i, _jPocket, TILE_LADDER);
                        var _iBack = i - _pocketDirection;
                        var _iFront = i + (_pocketSize * _pocketDirection);
                        var _tileBack = ds_grid_get(lvMap, _iBack, _jPocket);
                        var _tileFront = ds_grid_get(lvMap, _iFront, _jPocket);
                        
                        if (isVoid(ds_grid_get(lvMap, _iBack, _jPocket - 1)))
                            ds_grid_set(lvMap, _iBack, _jPocket - 1, TILE_VOID_FILL);
                        
                        if (isVoid(_tileBack))
                            ds_grid_set(lvMap, _iBack, _jPocket, TILE_SOLID);
                        else if (isOpen(_tileBack) && _tileBack != TILE_LADDER)
                            ds_grid_set(lvMap, _iBack, _jPocket, TILE_CORRIDOR_JUNCTION);
                        
                        if (isVoid(ds_grid_get(lvMap, _iFront, _jPocket - 1)))
                            ds_grid_set(lvMap, _iFront, _jPocket - 1, TILE_VOID_FILL);
                        
                        if (isVoid(_tileFront))
                            ds_grid_set(lvMap, _iFront, _jPocket, TILE_SOLID);
                        else if (isOpen(_tileFront) && _tileFront != TILE_LADDER)
                            ds_grid_set(lvMap, _iFront, _jPocket, TILE_CORRIDOR_JUNCTION);
                        
                        continue;
                    }
                    
                    if (!isOpen(_tileOnRight) && !isOpen(_tileOnLeft))
                    {
                        if (!isOpen(ds_grid_get(lvMap, i + 1, j + 1)) && !isOpen(ds_grid_get(lvMap, i - 1, j + 1)))
                        {
                            ds_grid_set(lvMap, i, j, TILE_CORRIDOR_VERT);
                            corridorCount++;
                            wallTreatPos++;
                        }
                        else
                        {
                            ds_grid_set(lvMap, i, j, TILE_CORRIDOR_VERT_MOUTH_S);
                        }
                        
                        continue;
                    }
                    
                    if (!isOpen(_tileAbove) && !isOpen(_tileOnLeft))
                    {
                        if (!isOpen(ds_grid_get(lvMap, i + 1, j + 1)))
                        {
                            ds_grid_set(lvMap, i, j, TILE_CORRIDOR_CORNER_TOP);
                            corridorCount++;
                        }
                        else
                        {
                            ds_grid_set(lvMap, i, j, TILE_OPEN_ALIGN_NW);
                        }
                        
                        ds_grid_set(lvMap, i, j - 1, TILE_SOLID_HALF);
                        
                        if (isVoid(ds_grid_get(lvMap, i - 1, j - 1)))
                            ds_grid_set(lvMap, i - 1, j - 1, TILE_VOID_FILL);
                        
                        continue;
                    }
                    
                    if (!isOpen(_tileOnRight) && !isOpen(_tileAbove))
                    {
                        if (!isOpen(ds_grid_get(lvMap, i - 1, j + 1)))
                        {
                            ds_grid_set(lvMap, i, j, TILE_CORRIDOR_CORNER_TOP);
                            corridorCount++;
                        }
                        else
                        {
                            ds_grid_set(lvMap, i, j, TILE_OPEN_ALIGN_NE);
                        }
                        
                        ds_grid_set(lvMap, i, j - 1, TILE_SOLID_HALF);
                        
                        if (isVoid(ds_grid_get(lvMap, i + 1, j - 1)))
                            ds_grid_set(lvMap, i + 1, j - 1, TILE_VOID_FILL);
                        
                        continue;
                    }
                    
                    if (!isOpen(_tileOnLeft) && !isOpen(_tileBelow))
                    {
                        if (!isOpen(ds_grid_get(lvMap, i + 1, j - 1)))
                        {
                            ds_grid_set(lvMap, i, j, TILE_CORRIDOR_CORNER_BOTTOM);
                            corridorCount++;
                        }
                        else
                        {
                            ds_grid_set(lvMap, i, j, TILE_OPEN_ALIGN_SW);
                        }
                        
                        continue;
                    }
                    
                    if (!isOpen(_tileOnRight) && !isOpen(_tileBelow))
                    {
                        if (!isOpen(ds_grid_get(lvMap, i - 1, j - 1)))
                        {
                            ds_grid_set(lvMap, i, j, TILE_CORRIDOR_CORNER_BOTTOM);
                            corridorCount++;
                        }
                        else
                        {
                            ds_grid_set(lvMap, i, j, TILE_OPEN_ALIGN_SE);
                        }
                    }
                }
                else if (_adjacentTiles == 3)
                {
                    ds_grid_set(lvMap, i, j, TILE_CORRIDOR_DEAD_END);
                    corridorCount++;
                    
                    if (!isOpen(_tileAbove))
                        ds_grid_set(lvMap, i, j - 1, TILE_SOLID_HALF);
                    
                    if (isVoid(ds_grid_get(lvMap, i - 1, j - 1)))
                        ds_grid_set(lvMap, i - 1, j - 1, TILE_VOID_FILL);
                    
                    if (isVoid(ds_grid_get(lvMap, i + 1, j - 1)))
                        ds_grid_set(lvMap, i + 1, j - 1, TILE_VOID_FILL);
                }
                else
                {
                }
            }
        }
    }
}
