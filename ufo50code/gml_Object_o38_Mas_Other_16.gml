var _currBiome = floor(global.g38_level * 0.5);
p1 = -4;
var starCount = 0;
var doorCount = 0;
loopCount = 0;
var doorCountMax;

if (global.g38_level == 0)
    doorCountMax = 3;
else if (global.g38_level == 10)
    doorCountMax = 10;
else if ((global.g38_level % 2) == 0)
    doorCountMax = 4;
else
    doorCountMax = 5;

var xStart = ds_grid_value_x(lvMap, 0, 0, overworldWidth, overworldHeight, TILE_STAGE_START);
var yStart = ds_grid_value_y(lvMap, 0, 0, overworldWidth, overworldHeight, TILE_STAGE_START);
var xTile = (_currBiome * 64) + 64;
var yTile = 0;

if (_currBiome > 2)
{
    xTile -= 256;
    yTile += 128;
}

for (var i = 0; i < overworldWidth; i++)
{
    for (var j = 0; j < overworldHeight; j++)
    {
        iSkip[i][j] = false;
        tSkip[i][j] = false;
    }
}

var _dsDoor = ds_list_create();

for (var i = 0; i < (doorCountMax - 1); i++)
    ds_list_add(_dsDoor, i + 1);

scrShuffle(_dsDoor);
var doorrand = floor(corridorCountH / doorCountMax);
var wtreatrand = floor(wallTreatPos / 3);

while (starCount < 16 || doorCount < doorCountMax)
{
    loopCount++;
    
    if (loopCount > 10)
    {
        room_restart();
        break;
    }
    
    for (var i = 0; i < overworldWidth; i++)
    {
        if (starCount == 16 && doorCount == doorCountMax && loopCount > 1)
            break;
        
        var j = overworldHeight - 1;
        
        for (; j >= 0; j--)
        {
            if (starCount == 16 && doorCount == doorCountMax && loopCount > 1)
                break;
            
            var _tile = ds_grid_get(lvMap, i, j);
            var xx = i * 16;
            var yy = j * 16;
            
            if (loopCount == 1 && !tSkip[i][j])
                scr38_lvGenTile(lvMap, i, j, xTile, yTile, _tile, 0, overworldWidth, overworldHeight, tSkip);
            
            if (_tile == TILE_VOID)
                continue;
            
            if (iSkip[i][j])
                continue;
            
            if (_tile == TILE_CORRIDOR_HORI && doorCount < doorCountMax && scrIRandomRange(0, doorrand) == 0 && !(isOpen(ds_grid_get(lvMap, i - 1, j + 1)) && isOpen(ds_grid_get(lvMap, i + 1, j + 1))) && !(loopCount < 8 && collision_rectangle(xx - 8, yy + 4, xx + 24, yy + 8, o38_Door, 0, 0)))
            {
                if (doorCount == (doorCountMax - 1))
                {
                    var door = instance_create(xx, yy, o38_DoorGoal);
                }
                else
                {
                    var doornum = ds_list_find_value(_dsDoor, doorCount);
                    var door = instance_create(xx, yy, o38_Door);
                    door.num = doornum;
                    
                    if (doornum == 3)
                    {
                        door.sprite_index = s38_DoorShop;
                        xDoorShop = xx;
                        yDoorShop = yy;
                    }
                }
                
                doorCount++;
                iSkip[i][j] = true;
            }
            else if (isCorridor(_tile) && starCount < 20 && scrIRandomRange(0, floor(corridorCount / 20)) == 0 && !collision_rectangle(xx - 8, yy - 8, xx + 24, yy + 24, o38_Star, 0, 0))
            {
                instance_create(xx + 8, yy + 8, o38_Star);
                scr38_lvGenTileAdd(bg38_UFO_II, 48, 32, 16, 16, xx, yy, 90);
                starCount++;
                iSkip[i][j] = true;
            }
            else if (loopCount > 1)
            {
            }
            else if (_tile == TILE_VOID_FILL || _tile == TILE_SOLID)
            {
                instance_create(xx, yy, oBlockSq);
            }
            else if (_tile == TILE_SOLID_HALF)
            {
                instance_create(xx, yy, oBlockThin);
            }
            else if (_tile == TILE_SOLID_WITH_LADDER)
            {
                instance_create(xx, yy, oBlockSq);
                instance_create(xx, yy, o38_Ladder);
                iSkip[i][j] = true;
            }
            else if (_tile == TILE_SOLID_HALF_WITH_LADDER)
            {
                instance_create(xx, yy, oBlockThin);
                instance_create(xx, yy, o38_Ladder);
                iSkip[i][j] = true;
            }
            else if (_tile == TILE_LADDER)
            {
                instance_create(xx, yy, o38_Ladder);
                iSkip[i][j] = true;
            }
            else if (_tile == TILE_CORRIDOR_VERT_MOUTH_S && scrIRandomRange(0, 4) == 0)
            {
                instance_create(xx, yy - 4, o38_TimeRing);
                scr38_lvGenTileAdd(bg38_UFO_II, 48, 32, 16, 16, xx, yy - 16, 90);
                scr38_lvGenTileAdd(bg38_UFO_II, 48, 32, 16, 16, xx, yy, 90);
                iSkip[i][j] = true;
            }
            else if (_tile == TILE_STAGE_START)
            {
                p1 = instance_create(xx + 8, yy + 12, o38_Isa);
                p1.face = 1;
                var parku = instance_create(xx + 24, yy + 12, o38_UfoParked);
                
                if (global.g38_item[ITEM_LEGENDARY_ARMOR])
                    parku.sprite_index = sUFOArmor;
                
                if (false && inspection_mode)
                {
                    with (o38_Isa)
                        instance_destroy();
                    
                    with (o38_UfoParked)
                        instance_destroy();
                }
                
                iSkip[i][j] = true;
                iSkip[i + 1][j] = true;
            }
            else if ((_tile == TILE_OPEN_ALIGN_S || _tile == TILE_OPEN_ALIGN_N || _tile == TILE_OPEN_ALIGN_W || _tile == TILE_OPEN_ALIGN_E) && scrIRandomRange(0, 50) == 0)
            {
                var egg = instance_create(xx + 8, yy + 8, o38_Egg);
                
                if (_tile == TILE_OPEN_ALIGN_S)
                {
                    egg.rot = 0;
                }
                else if (_tile == TILE_OPEN_ALIGN_N)
                {
                    egg.rot = 180;
                    egg.y = egg.y - 8;
                }
                else if (_tile == TILE_OPEN_ALIGN_W)
                {
                    egg.rot = 270;
                }
                else
                {
                    egg.rot = 90;
                }
                
                iSkip[i][j] = true;
            }
            else if (i > (xStart - 5) && i < (xStart + 5) && j > (yStart - 5) && j < (yStart + 5))
            {
            }
            else if ((_tile == TILE_OPEN_ALIGN_S || _tile == TILE_CORRIDOR_HORI) && scrIRandomRange(0, 20) == 0)
            {
                var block = instance_create(xx + 8, yy + 8, o38_BlockFragile);
                scr38_lvGenTileAdd(bg38_UFO_II, 48, 32, 16, 16, xx, yy, 90);
                
                if (scrIRandomRange(0, 15) == 0)
                {
                    block.sprite_index = s38_BlockSkull;
                    block.coinValue = 3;
                    block.armed = true;
                }
                
                iSkip[i][j] = true;
                
                if (_tile == TILE_OPEN_ALIGN_S)
                    iSkip[i][j - 1] = true;
            }
            else
            {
                if ((_tile == TILE_OPEN_ALIGN_W || _tile == TILE_OPEN_ALIGN_E || _tile == TILE_CORRIDOR_VERT) && scrIRandomRange(0, wtreatrand) == 0 && instance_number(o38_Walltreat) < 3)
                {
                    if (_tile == TILE_OPEN_ALIGN_W)
                        instance_create(xx - 16, yy, o38_Walltreat);
                    else if (_tile == TILE_OPEN_ALIGN_E)
                        instance_create(xx + 16, yy, o38_Walltreat);
                    else if (scrIRandomRange(0, 1) == 0)
                        instance_create(xx - 16, yy, o38_Walltreat);
                    else
                        instance_create(xx + 16, yy, o38_Walltreat);
                }
                
                if (_currBiome == BIOME_BURROWS)
                {
                    if (_tile == TILE_CORRIDOR_VERT && scrIRandomRange(0, 8) == 0)
                    {
                        instance_create(xx, yy, o38_Pistoner);
                        continue;
                    }
                    
                    if ((_tile == TILE_OPEN_ALIGN_S || _tile == TILE_CORRIDOR_HORI) && scrIRandomRange(0, 10) == 0 && !isOpen(ds_grid_get(lvMap, i - 1, j + 1)) && !isOpen(ds_grid_get(lvMap, i + 1, j + 1)))
                    {
                        with (instance_create(xx + 12, yy + 12, o38_eGrunt))
                            face = -1;
                        
                        with (instance_create(xx + 4, yy + 12, o38_eGrunt))
                            face = 1;
                        
                        continue;
                    }
                    
                    if (_tile == TILE_OPEN_ALIGN_N && scrIRandomRange(0, 50) == 0 && !ds_grid_value_exists(lvMap, i, j, min(i + 5, overworldWidth - 4), j, TILE_CORRIDOR_VERT))
                    {
                        instance_create(xx, yy - 8, o38_BlockLoose);
                        scr38_lvGenTileAdd(bg38_UFO_II, 48, 32, 16, 16, xx, yy - 8, 90);
                        continue;
                    }
                    
                    if ((_tile == TILE_OPEN_ALIGN_W || _tile == TILE_OPEN_ALIGN_E) && scrIRandomRange(0, 25) == 0)
                    {
                        var _turret = instance_create(xx + 8, yy + 8, o38_eTurret);
                        
                        if (scrIRandomRange(0, 40) == 0)
                        {
                            with (_turret)
                            {
                                sprite_index = s38_eTurretB;
                                type = 1;
                                coinValue = 4;
                            }
                        }
                        
                        scr38_lvGenTileAdd(bg38_UFO_II, 48, 32, 16, 16, xx, yy, 90);
                        continue;
                    }
                    
                    if ((_tile == TILE_OPEN_ALIGN_NW || _tile == TILE_OPEN_ALIGN_NE) && scrIRandomRange(0, 15) == 0)
                    {
                        instance_create(xx + 8, yy, o38_eCorek);
                        scr38_lvGenTileAdd(bg38_UFO_II, 48, 32, 16, 16, xx, yy - 8, 90);
                        continue;
                    }
                }
                else if (_currBiome == BIOME_MOIRE_WOODS)
                {
                    if (_tile == TILE_CORRIDOR_JUNCTION && scrIRandomRange(0, 20) == 0)
                    {
                        instance_create(xx, yy, o38_SpinnerNode);
                        continue;
                    }
                    
                    if (_tile == TILE_OPEN_ALIGN_S && scrIRandomRange(0, 20) == 0)
                    {
                        instance_create(xx + 8, yy + 8, o38_eTallhop);
                        scr38_lvGenTileAdd(bg38_UFO_II, 48, 32, 16, 16, xx, yy, 90);
                        continue;
                    }
                    
                    if (_tile == TILE_CORRIDOR_HORI && scrIRandomRange(0, 30) == 0 && ds_grid_get(lvMap, i + 1, j) == TILE_CORRIDOR_HORI)
                    {
                        instance_create(xx + 16, yy + 8, o38_eMaggot);
                        iSkip[i + 1][j] = true;
                        continue;
                    }
                    
                    if ((_tile == TILE_OPEN_ALIGN_W || _tile == TILE_OPEN_ALIGN_E) && scrIRandomRange(0, 25) == 0)
                    {
                        var _turret = instance_create(xx + 8, yy + 8, o38_eTurret);
                        
                        if (scrIRandomRange(0, 40) == 0)
                        {
                            with (_turret)
                            {
                                sprite_index = s38_eTurretB;
                                type = 1;
                                coinValue = 4;
                            }
                        }
                        
                        scr38_lvGenTileAdd(bg38_UFO_II, 48, 32, 16, 16, xx, yy, 90);
                        continue;
                    }
                    
                    if (_tile == TILE_OPEN_FREE && scrIRandomRange(0, 80) == 0)
                    {
                        instance_create(xx + 8, yy + 8, o38_eMine);
                        continue;
                    }
                }
                else if (_currBiome == BIOME_THE_RINK)
                {
                    if (((_tile == TILE_OPEN_ALIGN_W && ds_grid_get(lvMap, i + 2, j) == TILE_OPEN_FREE) || (_tile == TILE_OPEN_ALIGN_E && ds_grid_get(lvMap, i - 2, j) == TILE_OPEN_FREE)) && scrIRandomRange(0, 15) == 0)
                    {
                        instance_create(xx + 8, yy + 4, o38_eFloater);
                        continue;
                    }
                    
                    if ((_tile == TILE_OPEN_ALIGN_NW || _tile == TILE_OPEN_ALIGN_NE) && scrIRandomRange(0, 15) == 0)
                    {
                        instance_create(xx + 8, yy, o38_eCorek);
                        scr38_lvGenTileAdd(bg38_UFO_II, 48, 32, 16, 16, xx, yy - 8, 90);
                        continue;
                    }
                    
                    if (_tile == TILE_OPEN_ALIGN_S && scrIRandomRange(0, 15) == 0 && !isOpen(ds_grid_get(lvMap, i - 1, j + 1)) && !isOpen(ds_grid_get(lvMap, i + 1, j + 1)))
                    {
                        instance_create(xx + 8, yy + 8, o38_eTank);
                        continue;
                    }
                    
                    if (_tile == TILE_OPEN_FREE && scrIRandomRange(0, 120) == 0)
                    {
                        instance_create(xx + 8, yy + 8, o38_eDrone);
                        continue;
                    }
                    
                    if (_tile == TILE_OPEN_ALIGN_S && scrIRandomRange(0, 30) == 0 && ds_grid_get(lvMap, i, j + 1) == TILE_SOLID)
                    {
                        instance_create(xx, yy + 16, o38_BlockHotB);
                        continue;
                    }
                }
                else if (_currBiome == BIOME_VAALPOLIS)
                {
                    if (_tile == TILE_CORRIDOR_HORI && scrIRandomRange(0, 10) == 0 && !isOpen(ds_grid_get(lvMap, i - 1, j + 1)) && !isOpen(ds_grid_get(lvMap, i + 1, j + 1)))
                    {
                        with (instance_create(xx + 12, yy + 12, o38_eGrunt))
                            face = -1;
                        
                        with (instance_create(xx + 4, yy + 12, o38_eGrunt))
                            face = 1;
                        
                        continue;
                    }
                    
                    if (_tile == TILE_OPEN_ALIGN_S && scrIRandomRange(0, 25) == 0)
                    {
                        instance_create(xx + 8, yy + 8, o38_Trailorb);
                        continue;
                    }
                    
                    if (_tile == TILE_CORRIDOR_VERT && scrIRandomRange(0, 6) == 0)
                    {
                        instance_create(xx, yy, o38_Pistoner);
                        continue;
                    }
                    
                    if (_tile == TILE_OPEN_FREE && scrIRandomRange(0, 350) == 0)
                    {
                        var _worm;
                        _worm[0] = instance_create(xx + 10, yy + 8, o38_eWorm);
                        _worm[1] = instance_create(xx + 6, yy + 8, o38_eWorm);
                        _worm[2] = instance_create(xx + 8, yy + 6, o38_eWorm);
                        _worm[0].dir = 315;
                        _worm[1].dir = 225;
                        _worm[2].dir = 90;
                        
                        if (scrIRandomRange(0, 50) == 0)
                        {
                            for (var k = 0; k < 3; k++)
                            {
                                _worm[k].sprite_index = s38_eWormB;
                                _worm[k].spd = 1;
                                _worm[k].spread = 5;
                                _worm[k].coinValue = scrChoose(2, 2, 3);
                            }
                        }
                        
                        continue;
                    }
                    
                    if (_tile == TILE_OPEN_ALIGN_S && scrIRandomRange(0, 12) == 0)
                    {
                        instance_create(xx + 8, yy + 8, o38_eMask);
                        continue;
                    }
                    
                    if ((_tile == TILE_OPEN_ALIGN_W || _tile == TILE_OPEN_ALIGN_E) && scrIRandomRange(0, 30) == 0)
                    {
                        instance_create(xx + 8, yy + 8, o38_eWallcrab);
                        continue;
                    }
                    
                    if (_tile == TILE_OPEN_ALIGN_S && scrIRandomRange(0, 30) == 0 && ds_grid_get(lvMap, i, j + 1) == TILE_SOLID)
                    {
                        instance_create(xx, yy + 16, o38_BlockHotB);
                        continue;
                    }
                }
                else if (_currBiome == BIOME_GUT)
                {
                    if (_tile == TILE_OPEN_ALIGN_S && scrIRandomRange(0, 8) == 0)
                    {
                        instance_create(xx + 8, yy + 12, o38_eParasite);
                        continue;
                    }
                    
                    if (_tile == TILE_OPEN_FREE && scrIRandomRange(0, 100) == 0 && isOpen(ds_grid_get_min(lvMap, i - 1, j - 1, i + 1, j + 1)))
                    {
                        instance_create(xx + 8, yy + 8, o38_eEye);
                        scr38_lvGenTileAdd(bg38_UFO_II, 48, 32, 16, 16, xx, yy, 90);
                        continue;
                    }
                    
                    if (_tile == TILE_OPEN_ALIGN_W && scrIRandomRange(0, 20) == 0)
                    {
                        var _stem = instance_create(xx + 4, yy + 8, o38_eStem);
                        _stem.dir = 1;
                        continue;
                    }
                    
                    if (_tile == TILE_OPEN_ALIGN_E && scrIRandomRange(0, 20) == 0)
                    {
                        var _stem = instance_create(xx + 12, yy + 8, o38_eStem);
                        _stem.dir = -1;
                        continue;
                    }
                    
                    if ((_tile == TILE_OPEN_ALIGN_S || _tile == TILE_OPEN_ALIGN_SW || _tile == TILE_OPEN_ALIGN_SE) && scrIRandomRange(0, 5) == 0)
                    {
                        instance_create(xx, yy, o38_Acid);
                        var _tileOnRight = ds_grid_get(lvMap, i + 1, j);
                        
                        if (_tileOnRight == TILE_OPEN_ALIGN_S || _tileOnRight == TILE_OPEN_ALIGN_SE)
                        {
                            instance_create(xx + 16, yy, o38_Acid);
                            iSkip[i + 1][j] = true;
                        }
                        
                        continue;
                    }
                    
                    if ((_tile == TILE_OPEN_ALIGN_N || _tile == TILE_OPEN_ALIGN_NW || _tile == TILE_OPEN_ALIGN_NE) && scrIRandomRange(0, 8) == 0)
                    {
                        var acid = instance_create(xx, yy - 16, o38_Acid);
                        acid.flip = true;
                        continue;
                    }
                    
                    if (((_tile == TILE_OPEN_ALIGN_W && ds_grid_get(lvMap, i + 2, j) == TILE_OPEN_FREE) || (_tile == TILE_OPEN_ALIGN_E && ds_grid_get(lvMap, i - 2, j) == TILE_OPEN_FREE)) && scrIRandomRange(0, 20) == 0)
                    {
                        instance_create(xx + 8, yy + 4, o38_eFloater);
                        continue;
                    }
                }
                else if (_currBiome == BIOME_TEMPLE_GROUNDS)
                {
                    if (isCorridor(_tile) && scrIRandomRange(0, 50) == 0)
                    {
                        instance_create(xx + 8, yy + 8, o38_eFakestar);
                        scr38_lvGenTileAdd(bg38_UFO_II, 48, 32, 16, 16, xx, yy, 90);
                        continue;
                    }
                    
                    if (_tile == TILE_OPEN_ALIGN_S && scrIRandomRange(0, 10) == 0)
                    {
                        instance_create(xx + 8, yy + 8, o38_eFiresprite);
                        scr38_lvGenTileAdd(bg38_UFO_II, 48, 32, 16, 16, xx, yy, 90);
                        continue;
                    }
                    
                    if ((_tile == TILE_OPEN_ALIGN_NW || _tile == TILE_OPEN_ALIGN_NE) && scrIRandomRange(0, 20) == 0)
                    {
                        instance_create(xx + 8, yy, o38_Fakewall);
                        continue;
                    }
                    
                    if ((_tile == TILE_OPEN_ALIGN_SW || _tile == TILE_OPEN_ALIGN_SE) && scrIRandomRange(0, 20) == 0)
                    {
                        instance_create(xx + 8, yy + 8, o38_Fakewall);
                        continue;
                    }
                    
                    if (_tile == TILE_CORRIDOR_HORI && scrIRandomRange(0, 15) == 0 && ds_grid_get(lvMap, i + 1, j) == TILE_CORRIDOR_HORI && ds_grid_get(lvMap, i + 2, j) == TILE_CORRIDOR_HORI)
                    {
                        for (var k = 0; k < 3; k++)
                        {
                            var ycog;
                            
                            if ((k % 2) == 0)
                                ycog = 1;
                            else
                                ycog = -1;
                            
                            var _cog = instance_create(xx + (16 * k), yy + (16 * ycog), o38_Cogger);
                            
                            with (_cog)
                            {
                                if (ycog == -1)
                                    y -= 8;
                                
                                dir = -ycog;
                            }
                            
                            scr38_lvGenTileAdd(bg38_UFO_II, 48, 32, 16, 16, xx + (16 * k), yy, 90);
                            iSkip[i + k][j] = true;
                        }
                        
                        continue;
                    }
                    
                    if (_tile == TILE_CORRIDOR_JUNCTION && scrIRandomRange(0, 40) == 0)
                    {
                        instance_create(xx, yy, o38_SpinnerNode);
                        continue;
                    }
                }
                else if (_currBiome == BIOME_CREPELIA)
                {
                    if (_tile == TILE_OPEN_ALIGN_W && scrIRandomRange(0, 20) == 0)
                    {
                        var _magnet = instance_create(xx - 8, yy + 8, o38_Mag);
                        _magnet.face = 1;
                    }
                    else if (_tile == TILE_OPEN_ALIGN_E && scrIRandomRange(0, 20) == 0)
                    {
                        var _magnet = instance_create(xx + 24, yy + 8, o38_Mag);
                        _magnet.face = -1;
                    }
                    else if (_tile == TILE_OPEN_ALIGN_S && scrIRandomRange(0, 15) == 0)
                    {
                        instance_create(xx + 8, yy + 10, o38_eBoomer);
                    }
                    else if (_tile == TILE_OPEN_FREE && scrIRandomRange(0, 350) == 0)
                    {
                        var _worm;
                        _worm[0] = instance_create(xx + 10, yy + 8, o38_eWorm);
                        _worm[1] = instance_create(xx + 6, yy + 8, o38_eWorm);
                        _worm[2] = instance_create(xx + 8, yy + 6, o38_eWorm);
                        
                        for (var k = 0; k < 3; k++)
                        {
                            _worm[k].sprite_index = s38_eWormB;
                            _worm[k].dir = scrWrap(90 + (120 * k), 360);
                            _worm[k].spd = 1;
                            _worm[k].spread = 5;
                            _worm[k].coinValue = scrChoose(2, 2, 3);
                        }
                    }
                    else if (_tile == TILE_OPEN_FREE && scrIRandomRange(0, 200) == 0)
                    {
                        instance_create(xx + 8, yy + 8, o38_eMine);
                    }
                    else if ((_tile == TILE_OPEN_ALIGN_W || _tile == TILE_OPEN_ALIGN_E) && scrIRandomRange(0, 60) == 0)
                    {
                        var _turret = instance_create(xx + 8, yy + 8, o38_eTurret);
                        
                        with (_turret)
                        {
                            sprite_index = s38_eTurretB;
                            type = 1;
                            coinValue = 3;
                        }
                        
                        scr38_lvGenTileAdd(bg38_UFO_II, 48, 32, 16, 16, xx, yy, 90);
                    }
                    else
                    {
                        continue;
                    }
                }
            }
        }
    }
}

switch (_currBiome)
{
    case BIOME_BURROWS:
        var _enemySpawn = true;
        var _safety = 0;
        var i = scrIRandomRange(8, overworldWidth - 8);
        var j = scrIRandomRange(8, overworldHeight - 8);
        
        while (!isOpen(ds_grid_get_min(lvMap, i - 3, j - 3, i + 3, j + 3)))
        {
            i = scrIRandomRange(8, overworldWidth - 8);
            j = scrIRandomRange(8, overworldHeight - 8);
            
            if (_safety++ >= 50)
            {
                _enemySpawn = false;
                break;
            }
        }
        
        if (!_enemySpawn)
            break;
        
        var _x = i * 16;
        var _y = j * 16;
        instance_create((_x - 16) + 8, _y + 8, o38_eFly);
        instance_create(_x + 8, (_y - 16) + 8, o38_eFly);
        instance_create(_x + 16 + 8, _y + 8, o38_eFly);
        
        while (isOpen(ds_grid_get(lvMap, i, j - 1)))
            j--;
        
        if (ds_grid_get(lvMap, i + 1, j) >= TILE_OPEN_FREE && ds_grid_get(lvMap, i + 1, j + 1) >= TILE_OPEN_FREE && ds_grid_get(lvMap, i + 1, j - 1) < TILE_OPEN_FREE)
        {
            _x = i * 16;
            _y = j * 16;
            instance_create(_x + 16, (_y + 16) - 8, o38_eFlyNest);
            scr38_lvGenTileAdd(bg38_UFO_II, 48, 32, 16, 16, _x, _y - 8, 90);
            scr38_lvGenTileAdd(bg38_UFO_II, 48, 32, 16, 16, _x + 16, _y - 8, 90);
            scr38_lvGenTileAdd(bg38_UFO_II, 48, 32, 16, 16, _x, (_y + 16) - 8, 90);
            scr38_lvGenTileAdd(bg38_UFO_II, 48, 32, 16, 16, _x + 16, (_y + 16) - 8, 90);
        }
        
        break;
    
    case BIOME_MOIRE_WOODS:
        break;
    
    case BIOME_THE_RINK:
        var _enemySpawn = true;
        var _safety = 0;
        var i = scrIRandomRange(8, overworldWidth - 8);
        var j = scrIRandomRange(8, overworldHeight - 8);
        
        while (!isOpen(ds_grid_get_min(lvMap, i - 3, j - 3, i + 3, j + 4)))
        {
            i = scrIRandomRange(8, overworldWidth - 8);
            j = scrIRandomRange(8, overworldHeight - 8);
            
            if (_safety++ >= 50)
            {
                _enemySpawn = false;
                break;
            }
        }
        
        if (!_enemySpawn)
            break;
        
        var _x = i * 16;
        var _y = j * 16;
        instance_create(_x + 24, _y + 24, o38_eBattleship);
        break;
    
    case BIOME_VAALPOLIS:
        break;
    
    case BIOME_GUT:
        break;
    
    case BIOME_TEMPLE_GROUNDS:
        if (!global.g38_lights)
        {
            var _veil = instance_create(x, y, o38_Veil);
            _veil.yCamMax = (overworldHeight * 16) - 224;
        }
        
        break;
    
    case BIOME_CREPELIA:
        repeat (2)
        {
            var _enemySpawn = true;
            var _safety = 0;
            var i = scrIRandomRange(8, overworldWidth - 8);
            var j = scrIRandomRange(8, overworldHeight - 8);
            
            while (!isOpen(ds_grid_get_min(lvMap, i - 3, j - 3, i + 3, j + 4)))
            {
                i = scrIRandomRange(8, overworldWidth - 8);
                j = scrIRandomRange(8, overworldHeight - 8);
                
                if (_safety++ >= 50)
                {
                    _enemySpawn = false;
                    break;
                }
            }
            
            if (_enemySpawn)
            {
                var _x = i * 16;
                var _y = j * 16;
                instance_create(_x + 24, _y + 24, o38_eVyx);
            }
        }
        
        break;
}

with (o38_Door)
{
    if ((global.g38_level == 5 && num == 1) || (global.g38_level == 6 && num == 1) || (global.g38_level == 8 && num == 2) || (global.g38_level == 12 && num == 2))
    {
        sprite_index = s38_DoorLock;
        image_index = 1;
        open = false;
        keylock = true;
    }
}

if (instance_exists(p1))
{
    var _player = p1;
    
    with (oEnemy)
    {
        if (point_distance(x, y, _player.x, _player.y) < 128)
            instance_destroy();
    }
}

if (ds_exists(_dsDoor, ds_type_list))
    ds_list_destroy(_dsDoor);

_dsDoor = -1;
