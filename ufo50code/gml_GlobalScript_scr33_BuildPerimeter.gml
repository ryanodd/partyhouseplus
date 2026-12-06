function scr33_BuildPerimeter(arg0)
{
    var c = arg0;
    var levelWidth = (LEVEL_WIDTH * ATOM_WIDTH) + (2 * LEVEL_BORDER);
    var levelHeight = (LEVEL_HEIGHT * ATOM_HEIGHT) + (2 * LEVEL_BORDER);
    
    if (terrainNW == TERRAIN_OPEN || terrainNW == TERRAIN_SAND || terrainNW == TERRAIN_WATER)
    {
        instance_create(-32, (levelHeight / 2) - ATOM_HEIGHT, o33_WallRightTall);
        instance_create(-32, (levelHeight / 2) - (2 * ATOM_HEIGHT), o33_WallRightTall);
        instance_create((levelWidth / 2) - ATOM_WIDTH, -32, o33_WallDownWide);
        instance_create((levelWidth / 2) - (2 * ATOM_WIDTH), -32, o33_WallDownWide);
    }
    
    if (terrainNW == TERRAIN_WATER || terrainNW == TERRAIN_SAND)
    {
        var s;
        
        if (terrainNW == TERRAIN_SAND)
            s = 160;
        else
            s = 0;
        
        var obj;
        
        if (s)
            obj = o33_Sand;
        else
            obj = o33_Water;
        
        var neCap;
        
        if (terrainNW == terrainNE)
            neCap = 0;
        else
            neCap = -64;
        
        var swCap;
        
        if (terrainNW == terrainSW)
            swCap = 0;
        else
            swCap = -64;
        
        if (!s)
        {
            instance_create(((levelWidth / 2) - ATOM_WIDTH) + neCap, 0, o33_WaterWide);
            instance_create(((levelWidth / 2) - (2 * ATOM_WIDTH)) + neCap, 0, o33_WaterWide);
            instance_create(((levelWidth / 2) - ATOM_WIDTH) + neCap, 32, o33_WaterWide);
            instance_create(((levelWidth / 2) - (2 * ATOM_WIDTH)) + neCap, 32, o33_WaterWide);
        }
        else
        {
            instance_create(((levelWidth / 2) - ATOM_WIDTH) + neCap, 0, o33_SandWide);
            instance_create(((levelWidth / 2) - (2 * ATOM_WIDTH)) + neCap, 0, o33_SandWide);
            instance_create(((levelWidth / 2) - ATOM_WIDTH) + neCap, 32, o33_SandWide);
            instance_create(((levelWidth / 2) - (2 * ATOM_WIDTH)) + neCap, 32, o33_SandWide);
        }
        
        for (var i = 64; i < ((levelWidth / 2) + neCap); i += 16)
        {
            var alt = (i / 16) % 2;
            alt *= 16;
            tile_add(bg33_MarbleHeroes, 96 + alt, 256 + s, 16, 32, i, 0, 2900);
            tile_add(bg33_MarbleHeroes, 96 + alt, 256 + s, 16, 32, i, 32, 2900);
            tile_add(bg33_MarbleHeroes, 96 + alt, 320 + s, 16, 32, i, 64, 2900);
        }
        
        if (!s)
        {
            instance_create(0, ((levelHeight / 2) - ATOM_HEIGHT) + swCap, o33_WaterTall);
            instance_create(0, ((levelHeight / 2) - (2 * ATOM_HEIGHT)) + swCap, o33_WaterTall);
            instance_create(32, ((levelHeight / 2) - ATOM_HEIGHT) + swCap, o33_WaterTall);
            instance_create(32, ((levelHeight / 2) - (2 * ATOM_HEIGHT)) + swCap, o33_WaterTall);
        }
        else
        {
            instance_create(0, ((levelHeight / 2) - ATOM_HEIGHT) + swCap, o33_SandTall);
            instance_create(0, ((levelHeight / 2) - (2 * ATOM_HEIGHT)) + swCap, o33_SandTall);
            instance_create(32, ((levelHeight / 2) - ATOM_HEIGHT) + swCap, o33_SandTall);
            instance_create(32, ((levelHeight / 2) - (2 * ATOM_HEIGHT)) + swCap, o33_SandTall);
        }
        
        for (var i = 64; i < ((levelHeight / 2) + swCap); i += 16)
        {
            var alt = (i / 16) % 2;
            alt *= 16;
            tile_add(bg33_MarbleHeroes, 96, 256 + s + alt, 32, 16, 0, i, 2900);
            tile_add(bg33_MarbleHeroes, 96, 256 + s + alt, 32, 16, 32, i, 2900);
            tile_add(bg33_MarbleHeroes, 160, 256 + s + alt, 32, 16, 64, i, 2900);
        }
        
        if (swCap != false)
        {
            tile_add(bg33_MarbleHeroes, 96, 320 + s, 32, 32, 0, (levelHeight / 2) + swCap, 2900);
            tile_add(bg33_MarbleHeroes, 96, 320 + s, 32, 32, 32, (levelHeight / 2) + swCap, 2900);
            tile_add(bg33_MarbleHeroes, 128, 320 + s, 32, 32, 64, (levelHeight / 2) + swCap, 2900);
        }
        
        if (neCap != false)
        {
            tile_add(bg33_MarbleHeroes, 160, 256 + s, 32, 32, (levelWidth / 2) + neCap, 0, 2900);
            tile_add(bg33_MarbleHeroes, 160, 256 + s, 32, 32, (levelWidth / 2) + neCap, 32, 2900);
            tile_add(bg33_MarbleHeroes, 128, 320 + s, 32, 32, (levelWidth / 2) + neCap, 64, 2900);
        }
        
        instance_create(0, 0, obj);
        tile_add(bg33_MarbleHeroes, 96, 256 + s, 32, 32, 0, 0, 2900);
        instance_create(32, 0, obj);
        tile_add(bg33_MarbleHeroes, 96, 256 + s, 32, 32, 32, 0, 2900);
        instance_create(0, 32, obj);
        tile_add(bg33_MarbleHeroes, 96, 256 + s, 32, 32, 0, 32, 2900);
        instance_create(32, 32, obj);
        tile_add(bg33_MarbleHeroes, 96, 256 + s, 32, 32, 32, 32, 2900);
        tile_add(bg33_MarbleHeroes, 128, 304 + s, 16, 16, 64, 64, 2900);
    }
    
    if (terrainNW == TERRAIN_WALL)
    {
        instance_create(32, (levelHeight / 2) - ATOM_HEIGHT, o33_WallRightTall);
        instance_create(32, (levelHeight / 2) - (2 * ATOM_HEIGHT), o33_WallRightTall);
        
        for (var i = 0; i < (levelHeight / 2); i += 16)
        {
            var alt = (i / 16) % 2;
            alt *= 16;
            tile_add(bg33_MarbleHeroes, 96 + c, 96 + alt, 32, 16, 0, i, 2900);
            tile_add(bg33_MarbleHeroes, 32 + c, 96 + alt, 32, 16, 32, i, 2900);
        }
        
        instance_create((levelWidth / 2) - ATOM_WIDTH, 32, o33_WallDownWide);
        instance_create((levelWidth / 2) - (2 * ATOM_WIDTH), 32, o33_WallDownWide);
        
        for (var i = 0; i < (levelWidth / 2); i += 16)
        {
            var alt = (i / 16) % 2;
            alt *= 16;
            tile_add(bg33_MarbleHeroes, 96 + c + alt, 96, 16, 32, i, 0, 2900);
            tile_add(bg33_MarbleHeroes, 96 + c + alt, 32, 16, 32, i, 32, 2900);
            tile_add(bg33_MarbleHeroes, 96 + c + alt, 64, 16, 32, i, 64, 2950);
        }
        
        if (terrainSW != TERRAIN_WALL)
        {
            instance_create(0, levelHeight / 2, o33_WallDown);
            instance_create(32, levelHeight / 2, o33_WallDownRight);
            tile_add(bg33_MarbleHeroes, 96 + c, 32, 32, 32, 0, levelHeight / 2, 2900);
            tile_add(bg33_MarbleHeroes, 64 + c, 64, 32, 32, 32, levelHeight / 2, 2900);
        }
        
        if (terrainNE != TERRAIN_WALL)
        {
            instance_create(levelWidth / 2, 0, o33_WallRight);
            instance_create(levelWidth / 2, 32, o33_WallDownRight);
            tile_add(bg33_MarbleHeroes, 32 + c, 96, 32, 32, levelWidth / 2, 0, 2900);
            tile_add(bg33_MarbleHeroes, 64 + c, 64, 32, 32, levelWidth / 2, 32, 2900);
        }
        
        instance_create(64, 64, o33_WallDownRight);
        tile_add(bg33_MarbleHeroes, 64 + c, 32, 32, 32, 64, 32, 2000);
        tile_add(bg33_MarbleHeroes, 64 + c, 32, 32, 32, 32, 64, 2000);
        tile_add(bg33_MarbleHeroes, 96 + c, 96, 32, 32, 32, 32, 2000);
        tile_add(bg33_MarbleHeroes, 64 + c, 64, 32, 32, 64, 64, 2000);
        tile_add(bg33_MarbleHeroes, 96 + c, 96, 32, 32, 0, 0, 2000);
        tile_add(bg33_MarbleHeroes, 96 + c, 96, 32, 32, 32, 0, 2000);
        tile_add(bg33_MarbleHeroes, 96 + c, 96, 32, 32, 0, 32, 2000);
    }
    
    if (terrainNE == TERRAIN_OPEN || terrainNE == TERRAIN_SAND || terrainNE == TERRAIN_WATER)
    {
        instance_create(levelWidth / 2, -32, o33_WallDownWide);
        instance_create((levelWidth / 2) + ATOM_WIDTH, -32, o33_WallDownWide);
        instance_create(levelWidth, (levelHeight / 2) - ATOM_HEIGHT, o33_WallLeftTall);
        instance_create(levelWidth, (levelHeight / 2) - (2 * ATOM_HEIGHT), o33_WallLeftTall);
    }
    
    if (terrainNE == TERRAIN_WATER || terrainNE == TERRAIN_SAND)
    {
        var s;
        
        if (terrainNE == TERRAIN_SAND)
            s = 160;
        else
            s = 0;
        
        var obj;
        
        if (s)
            obj = o33_Sand;
        else
            obj = o33_Water;
        
        var nwCap;
        
        if (terrainNE == terrainNW)
            nwCap = 0;
        else
            nwCap = 64;
        
        var seCap;
        
        if (terrainNE == terrainSE)
            seCap = 0;
        else
            seCap = -64;
        
        if (!s)
        {
            instance_create((levelWidth / 2) + nwCap, 0, o33_WaterWide);
            instance_create((levelWidth / 2) + ATOM_WIDTH + nwCap, 0, o33_WaterWide);
            instance_create((levelWidth / 2) + nwCap, 32, o33_WaterWide);
            instance_create((levelWidth / 2) + ATOM_WIDTH + nwCap, 32, o33_WaterWide);
        }
        else
        {
            instance_create((levelWidth / 2) + nwCap, 0, o33_SandWide);
            instance_create((levelWidth / 2) + ATOM_WIDTH + nwCap, 0, o33_SandWide);
            instance_create((levelWidth / 2) + nwCap, 32, o33_SandWide);
            instance_create((levelWidth / 2) + ATOM_WIDTH + nwCap, 32, o33_SandWide);
        }
        
        var i = (levelWidth / 2) + nwCap;
        
        while (i < (levelWidth - 64))
        {
            var alt = (i / 16) % 2;
            alt *= 16;
            tile_add(bg33_MarbleHeroes, 96 + alt, 256 + s, 16, 32, i, 0, 2900);
            tile_add(bg33_MarbleHeroes, 96 + alt, 256 + s, 16, 32, i, 32, 2900);
            tile_add(bg33_MarbleHeroes, 96 + alt, 320 + s, 16, 32, i, 64, 2900);
            i += 16;
        }
        
        if (!s)
        {
            instance_create(levelWidth - 64, ((levelHeight / 2) - ATOM_HEIGHT) + seCap, o33_WaterTall);
            instance_create(levelWidth - 64, ((levelHeight / 2) - (2 * ATOM_HEIGHT)) + seCap, o33_WaterTall);
            instance_create(levelWidth - 32, ((levelHeight / 2) - ATOM_HEIGHT) + seCap, o33_WaterTall);
            instance_create(levelWidth - 32, ((levelHeight / 2) - (2 * ATOM_HEIGHT)) + seCap, o33_WaterTall);
        }
        else
        {
            instance_create(levelWidth - 64, ((levelHeight / 2) - ATOM_HEIGHT) + seCap, o33_SandTall);
            instance_create(levelWidth - 64, ((levelHeight / 2) - (2 * ATOM_HEIGHT)) + seCap, o33_SandTall);
            instance_create(levelWidth - 32, ((levelHeight / 2) - ATOM_HEIGHT) + seCap, o33_SandTall);
            instance_create(levelWidth - 32, ((levelHeight / 2) - (2 * ATOM_HEIGHT)) + seCap, o33_SandTall);
        }
        
        for (i = 64; i < ((levelHeight / 2) + seCap); i += 16)
        {
            var alt = (i / 16) % 2;
            alt *= 16;
            tile_add(bg33_MarbleHeroes, 96, 256 + s + alt, 32, 16, levelWidth - 32, i, 2900);
            tile_add(bg33_MarbleHeroes, 96, 256 + s + alt, 32, 16, levelWidth - 64, i, 2900);
            tile_add(bg33_MarbleHeroes, 32, 256 + s + alt, 32, 16, levelWidth - 96, i, 2900);
        }
        
        if (nwCap != false)
        {
            tile_add(bg33_MarbleHeroes, 32, 256 + s, 32, 32, ((levelWidth / 2) - 32) + nwCap, 0, 2900);
            tile_add(bg33_MarbleHeroes, 32, 256 + s, 32, 32, ((levelWidth / 2) - 32) + nwCap, 32, 2900);
            tile_add(bg33_MarbleHeroes, 64, 320 + s, 32, 32, ((levelWidth / 2) - 32) + nwCap, 64, 2900);
        }
        
        if (seCap != false)
        {
            tile_add(bg33_MarbleHeroes, 96, 320 + s, 32, 32, levelWidth - 32, (levelHeight / 2) + seCap, 2900);
            tile_add(bg33_MarbleHeroes, 96, 320 + s, 32, 32, levelWidth - 64, (levelHeight / 2) + seCap, 2900);
            tile_add(bg33_MarbleHeroes, 64, 320 + s, 32, 32, levelWidth - 96, (levelHeight / 2) + seCap, 2900);
        }
        
        instance_create(levelWidth - 64, 0, obj);
        tile_add(bg33_MarbleHeroes, 96, 256 + s, 32, 32, levelWidth - 64, 0, 2900);
        instance_create(levelWidth - 64, 32, obj);
        tile_add(bg33_MarbleHeroes, 96, 256 + s, 32, 32, levelWidth - 64, 32, 2900);
        instance_create(levelWidth - 32, 32, obj);
        tile_add(bg33_MarbleHeroes, 96, 256 + s, 32, 32, levelWidth - 32, 32, 2900);
        instance_create(levelWidth - 32, 0, obj);
        tile_add(bg33_MarbleHeroes, 96, 256 + s, 32, 32, levelWidth - 32, 0, 2900);
        tile_add(bg33_MarbleHeroes, 80, 304 + s, 16, 16, levelWidth - 80, 64, 2900);
    }
    
    if (terrainNE == TERRAIN_WALL)
    {
        instance_create(levelWidth - 64, (levelHeight / 2) - ATOM_HEIGHT, o33_WallLeftTall);
        instance_create(levelWidth - 64, (levelHeight / 2) - (2 * ATOM_HEIGHT), o33_WallLeftTall);
        
        for (i = 0; i < (levelHeight / 2); i += 16)
        {
            var alt = (i / 16) % 2;
            alt *= 16;
            tile_add(bg33_MarbleHeroes, 96 + c, 96 + alt, 32, 16, levelWidth - 32, i, 2900);
            tile_add(bg33_MarbleHeroes, 160 + c, 96 + alt, 32, 16, levelWidth - 64, i, 2900);
        }
        
        instance_create(levelWidth / 2, 32, o33_WallDownWide);
        instance_create((levelWidth / 2) + ATOM_WIDTH, 32, o33_WallDownWide);
        var i = levelWidth / 2;
        
        while (i < levelWidth)
        {
            var alt = (i / 16) % 2;
            alt *= 16;
            tile_add(bg33_MarbleHeroes, 96 + c + alt, 96, 16, 32, i, 0, 2900);
            tile_add(bg33_MarbleHeroes, 96 + c + alt, 32, 16, 32, i, 32, 2900);
            tile_add(bg33_MarbleHeroes, 96 + c + alt, 64, 16, 32, i, 64, 2950);
            i += 16;
        }
        
        if (terrainSE != TERRAIN_WALL)
        {
            instance_create(levelWidth - 32, levelHeight / 2, o33_WallDown);
            instance_create(levelWidth - 64, levelHeight / 2, o33_WallDownLeft);
            tile_add(bg33_MarbleHeroes, 128 + c, 64, 32, 32, levelWidth - 64, levelHeight / 2, 2900);
            tile_add(bg33_MarbleHeroes, 96 + c, 32, 32, 32, levelWidth - 32, levelHeight / 2, 2900);
        }
        
        if (terrainNW != TERRAIN_WALL)
        {
            instance_create((levelWidth / 2) - 32, 0, o33_WallLeft);
            instance_create((levelWidth / 2) - 32, 32, o33_WallDownLeft);
            tile_add(bg33_MarbleHeroes, 128 + c, 64, 32, 32, (levelWidth / 2) - 32, 32, 2900);
            tile_add(bg33_MarbleHeroes, 160 + c, 96, 32, 32, (levelWidth / 2) - 32, 0, 2900);
        }
        
        instance_create(levelWidth - 96, 64, o33_WallDownLeft);
        tile_add(bg33_MarbleHeroes, 96 + c, 96, 32, 32, levelWidth - 64, 32, 2000);
        tile_add(bg33_MarbleHeroes, 128 + c, 32, 32, 32, levelWidth - 96, 32, 2000);
        tile_add(bg33_MarbleHeroes, 128 + c, 32, 32, 32, levelWidth - 64, 64, 2000);
        tile_add(bg33_MarbleHeroes, 128 + c, 64, 32, 32, levelWidth - 96, 64, 2000);
        tile_add(bg33_MarbleHeroes, 96 + c, 96, 32, 32, levelWidth - 32, 0, 2000);
        tile_add(bg33_MarbleHeroes, 96 + c, 96, 32, 32, levelWidth - 64, 0, 2000);
        tile_add(bg33_MarbleHeroes, 96 + c, 96, 32, 32, levelWidth - 32, 32, 2000);
    }
    
    if (terrainSW == TERRAIN_OPEN || terrainSW == TERRAIN_SAND || terrainSW == TERRAIN_WATER)
    {
        instance_create(-32, levelHeight / 2, o33_WallRightTall);
        instance_create(-32, (levelHeight / 2) + ATOM_HEIGHT, o33_WallRightTall);
        instance_create((levelWidth / 2) - ATOM_WIDTH, levelHeight, o33_WallUpWide);
        instance_create((levelWidth / 2) - (2 * ATOM_WIDTH), levelHeight, o33_WallUpWide);
    }
    
    if (terrainSW == TERRAIN_WATER || terrainSW == TERRAIN_SAND)
    {
        var s;
        
        if (terrainSW == TERRAIN_SAND)
            s = 160;
        else
            s = 0;
        
        var obj;
        
        if (s)
            obj = o33_Sand;
        else
            obj = o33_Water;
        
        var nwCap;
        
        if (terrainSW == terrainNW)
            nwCap = 0;
        else
            nwCap = 64;
        
        var seCap;
        
        if (terrainSW == terrainSE)
            seCap = 0;
        else
            seCap = -64;
        
        if (!s)
        {
            instance_create(((levelWidth / 2) - ATOM_WIDTH) + seCap, levelHeight - 32, o33_WaterWide);
            instance_create(((levelWidth / 2) - (2 * ATOM_WIDTH)) + seCap, levelHeight - 32, o33_WaterWide);
            instance_create(((levelWidth / 2) - ATOM_WIDTH) + seCap, levelHeight - 64, o33_WaterWide);
            instance_create(((levelWidth / 2) - (2 * ATOM_WIDTH)) + seCap, levelHeight - 64, o33_WaterWide);
        }
        else
        {
            instance_create(((levelWidth / 2) - ATOM_WIDTH) + seCap, levelHeight - 32, o33_SandWide);
            instance_create(((levelWidth / 2) - (2 * ATOM_WIDTH)) + seCap, levelHeight - 32, o33_SandWide);
            instance_create(((levelWidth / 2) - ATOM_WIDTH) + seCap, levelHeight - 64, o33_SandWide);
            instance_create(((levelWidth / 2) - (2 * ATOM_WIDTH)) + seCap, levelHeight - 64, o33_SandWide);
        }
        
        for (i = 64; i < ((levelWidth / 2) + seCap); i += 16)
        {
            var alt = (i / 16) % 2;
            alt *= 16;
            tile_add(bg33_MarbleHeroes, 96 + alt, 256 + s, 16, 32, i, levelHeight - 32, 2900);
            tile_add(bg33_MarbleHeroes, 96 + alt, 256 + s, 16, 32, i, levelHeight - 64, 2900);
            tile_add(bg33_MarbleHeroes, 96 + alt, 192 + s, 16, 32, i, levelHeight - 96, 2900);
        }
        
        if (!s)
        {
            instance_create(0, (levelHeight / 2) + nwCap, o33_WaterTall);
            instance_create(0, (levelHeight / 2) + ATOM_HEIGHT + nwCap, o33_WaterTall);
            instance_create(32, (levelHeight / 2) + nwCap, o33_WaterTall);
            instance_create(32, (levelHeight / 2) + ATOM_HEIGHT + nwCap, o33_WaterTall);
        }
        else
        {
            instance_create(0, (levelHeight / 2) + nwCap, o33_SandTall);
            instance_create(0, (levelHeight / 2) + ATOM_WIDTH + nwCap, o33_SandTall);
            instance_create(32, (levelHeight / 2) + nwCap, o33_SandTall);
            instance_create(32, (levelHeight / 2) + ATOM_WIDTH + nwCap, o33_SandTall);
        }
        
        var i = (levelHeight / 2) + nwCap;
        
        while (i < (levelHeight - 64))
        {
            var alt = (i / 16) % 2;
            alt *= 16;
            tile_add(bg33_MarbleHeroes, 96, 256 + s + alt, 32, 16, 0, i, 2900);
            tile_add(bg33_MarbleHeroes, 96, 256 + s + alt, 32, 16, 32, i, 2900);
            tile_add(bg33_MarbleHeroes, 160, 256 + s + alt, 32, 16, 64, i, 2900);
            i += 16;
        }
        
        if (nwCap != false)
        {
            tile_add(bg33_MarbleHeroes, 96, 192 + s, 32, 32, 0, ((levelHeight / 2) - 32) + nwCap, 2900);
            tile_add(bg33_MarbleHeroes, 96, 192 + s, 32, 32, 32, ((levelHeight / 2) - 32) + nwCap, 2900);
            tile_add(bg33_MarbleHeroes, 128, 192 + s, 32, 32, 64, ((levelHeight / 2) - 32) + nwCap, 2900);
        }
        
        if (seCap != false)
        {
            tile_add(bg33_MarbleHeroes, 160, 256 + s, 32, 32, (levelWidth / 2) + seCap, levelHeight - 32, 2900);
            tile_add(bg33_MarbleHeroes, 160, 256 + s, 32, 32, (levelWidth / 2) + seCap, levelHeight - 64, 2900);
            tile_add(bg33_MarbleHeroes, 128, 192 + s, 32, 32, (levelWidth / 2) + seCap, levelHeight - 96, 2900);
        }
        
        instance_create(0, levelHeight - 64, obj);
        tile_add(bg33_MarbleHeroes, 96, 256 + s, 32, 32, 0, levelHeight - 64, 2900);
        instance_create(32, levelHeight - 64, obj);
        tile_add(bg33_MarbleHeroes, 96, 256 + s, 32, 32, 32, levelHeight - 64, 2900);
        instance_create(0, levelHeight - 32, obj);
        tile_add(bg33_MarbleHeroes, 96, 256 + s, 32, 32, 0, levelHeight - 32, 2900);
        instance_create(32, levelHeight - 32, obj);
        tile_add(bg33_MarbleHeroes, 96, 256 + s, 32, 32, 32, levelHeight - 32, 2900);
        tile_add(bg33_MarbleHeroes, 128, 224 + s, 16, 16, 64, levelHeight - 80, 2900);
    }
    
    if (terrainSW == TERRAIN_WALL)
    {
        instance_create(32, levelHeight / 2, o33_WallRightTall);
        instance_create(32, (levelHeight / 2) + ATOM_HEIGHT, o33_WallRightTall);
        var i = levelHeight / 2;
        
        while (i < levelHeight)
        {
            var alt = (i / 16) % 2;
            alt *= 16;
            tile_add(bg33_MarbleHeroes, 96 + c, 96 + alt, 32, 16, 0, i, 2900);
            tile_add(bg33_MarbleHeroes, 32 + c, 96 + alt, 32, 16, 32, i, 2900);
            i += 16;
        }
        
        instance_create((levelWidth / 2) - ATOM_WIDTH, levelHeight - 64, o33_WallUpWide);
        instance_create((levelWidth / 2) - (2 * ATOM_WIDTH), levelHeight - 64, o33_WallUpWide);
        
        for (i = 0; i < (levelWidth / 2); i += 16)
        {
            var alt = (i / 16) % 2;
            alt *= 16;
            tile_add(bg33_MarbleHeroes, 96 + c + alt, 96, 16, 32, i, levelHeight - 32, 2900);
            tile_add(bg33_MarbleHeroes, 96 + c + alt, 160, 16, 32, i, levelHeight - 64, 2900);
        }
        
        if (terrainNW != TERRAIN_WALL)
        {
            instance_create(0, (levelHeight / 2) - 32, o33_WallUp);
            instance_create(32, (levelHeight / 2) - 32, o33_WallUpRight);
            tile_add(bg33_MarbleHeroes, 96 + c, 160, 32, 32, 0, (levelHeight / 2) - 32, 2900);
            tile_add(bg33_MarbleHeroes, 64 + c, 128, 32, 32, 32, (levelHeight / 2) - 32, 2900);
        }
        
        if (terrainSE != TERRAIN_WALL)
        {
            instance_create(levelWidth / 2, levelHeight - 64, o33_WallUpRight);
            instance_create(levelWidth / 2, levelHeight - 32, o33_WallRight);
            tile_add(bg33_MarbleHeroes, 64 + c, 128, 32, 32, levelWidth / 2, levelHeight - 64, 2900);
            tile_add(bg33_MarbleHeroes, 32 + c, 96, 32, 32, levelWidth / 2, levelHeight - 32, 2900);
        }
        
        instance_create(64, levelHeight - 96, o33_WallUpRight);
        tile_add(bg33_MarbleHeroes, 96 + c, 96, 32, 32, 32, levelHeight - 64, 2000);
        tile_add(bg33_MarbleHeroes, 64 + c, 160, 32, 32, 32, levelHeight - 96, 2000);
        tile_add(bg33_MarbleHeroes, 64 + c, 160, 32, 32, 64, levelHeight - 64, 2000);
        tile_add(bg33_MarbleHeroes, 64 + c, 128, 32, 32, 64, levelHeight - 96, 2000);
        tile_add(bg33_MarbleHeroes, 96 + c, 96, 32, 32, 0, levelHeight - 32, 2000);
        tile_add(bg33_MarbleHeroes, 96 + c, 96, 32, 32, 32, levelHeight - 32, 2000);
        tile_add(bg33_MarbleHeroes, 96 + c, 96, 32, 32, 0, levelHeight - 64, 2000);
    }
    
    if (terrainSE == TERRAIN_OPEN || terrainSE == TERRAIN_SAND || terrainSE == TERRAIN_WATER)
    {
        instance_create(levelWidth, levelHeight / 2, o33_WallLeftTall);
        instance_create(levelWidth, (levelHeight / 2) + ATOM_HEIGHT, o33_WallLeftTall);
        instance_create(levelWidth / 2, levelHeight, o33_WallUpWide);
        instance_create((levelWidth / 2) + ATOM_WIDTH, levelHeight, o33_WallUpWide);
    }
    
    if (terrainSE == TERRAIN_WATER || terrainSE == TERRAIN_SAND)
    {
        var s;
        
        if (terrainSE == TERRAIN_SAND)
            s = 160;
        else
            s = 0;
        
        var obj;
        
        if (s)
            obj = o33_Sand;
        else
            obj = o33_Water;
        
        var neCap;
        
        if (terrainSE == terrainNE)
            neCap = 0;
        else
            neCap = 64;
        
        var swCap;
        
        if (terrainSE == terrainSW)
            swCap = 0;
        else
            swCap = 64;
        
        if (!s)
        {
            instance_create((levelWidth / 2) + swCap, levelHeight - 32, o33_WaterWide);
            instance_create((levelWidth / 2) + ATOM_WIDTH + swCap, levelHeight - 32, o33_WaterWide);
            instance_create((levelWidth / 2) + swCap, levelHeight - 64, o33_WaterWide);
            instance_create((levelWidth / 2) + ATOM_WIDTH + swCap, levelHeight - 64, o33_WaterWide);
        }
        else
        {
            instance_create((levelWidth / 2) + swCap, levelHeight - 32, o33_SandWide);
            instance_create((levelWidth / 2) + ATOM_WIDTH + swCap, levelHeight - 32, o33_SandWide);
            instance_create((levelWidth / 2) + swCap, levelHeight - 64, o33_SandWide);
            instance_create((levelWidth / 2) + ATOM_WIDTH + swCap, levelHeight - 64, o33_SandWide);
        }
        
        var i = (levelWidth / 2) + swCap;
        
        while (i < (levelWidth - 64))
        {
            var alt = (i / 16) % 2;
            alt *= 16;
            tile_add(bg33_MarbleHeroes, 96 + alt, 256 + s, 16, 32, i, levelHeight - 32, 2900);
            tile_add(bg33_MarbleHeroes, 96 + alt, 256 + s, 16, 32, i, levelHeight - 64, 2900);
            tile_add(bg33_MarbleHeroes, 96 + alt, 192 + s, 16, 32, i, levelHeight - 96, 2900);
            i += 16;
        }
        
        if (!s)
        {
            instance_create(levelWidth - 64, (levelHeight / 2) + neCap, o33_WaterTall);
            instance_create(levelWidth - 64, (levelHeight / 2) + ATOM_HEIGHT + neCap, o33_WaterTall);
            instance_create(levelWidth - 32, (levelHeight / 2) + neCap, o33_WaterTall);
            instance_create(levelWidth - 32, (levelHeight / 2) + ATOM_HEIGHT + neCap, o33_WaterTall);
        }
        else
        {
            instance_create(levelWidth - 64, (levelHeight / 2) + neCap, o33_SandTall);
            instance_create(levelWidth - 64, (levelHeight / 2) + ATOM_HEIGHT + neCap, o33_SandTall);
            instance_create(levelWidth - 32, (levelHeight / 2) + neCap, o33_SandTall);
            instance_create(levelWidth - 32, (levelHeight / 2) + ATOM_HEIGHT + neCap, o33_SandTall);
        }
        
        i = (levelHeight / 2) + neCap;
        
        while (i < (levelHeight - 64))
        {
            var alt = (i / 16) % 2;
            alt *= 16;
            tile_add(bg33_MarbleHeroes, 96, 256 + s + alt, 32, 16, levelWidth - 32, i, 2900);
            tile_add(bg33_MarbleHeroes, 96, 256 + s + alt, 32, 16, levelWidth - 64, i, 2900);
            tile_add(bg33_MarbleHeroes, 32, 256 + s + alt, 32, 16, levelWidth - 96, i, 2900);
            i += 16;
        }
        
        if (neCap != false)
        {
            tile_add(bg33_MarbleHeroes, 96, 192 + s, 32, 32, levelWidth - 32, ((levelHeight / 2) - 32) + neCap, 2900);
            tile_add(bg33_MarbleHeroes, 96, 192 + s, 32, 32, levelWidth - 64, ((levelHeight / 2) - 32) + neCap, 2900);
            tile_add(bg33_MarbleHeroes, 64, 192 + s, 32, 32, levelWidth - 96, ((levelHeight / 2) - 32) + neCap, 2900);
        }
        
        if (swCap != false)
        {
            tile_add(bg33_MarbleHeroes, 32, 256 + s, 32, 32, ((levelWidth / 2) - 32) + swCap, levelHeight - 32, 2900);
            tile_add(bg33_MarbleHeroes, 32, 256 + s, 32, 32, ((levelWidth / 2) - 32) + swCap, levelHeight - 64, 2900);
            tile_add(bg33_MarbleHeroes, 64, 192 + s, 32, 32, ((levelWidth / 2) - 32) + swCap, levelHeight - 96, 2900);
        }
        
        instance_create(levelWidth - 64, levelHeight - 64, obj);
        tile_add(bg33_MarbleHeroes, 96, 256 + s, 32, 32, levelWidth - 64, levelHeight - 64, 2900);
        instance_create(levelWidth - 64, levelHeight - 32, obj);
        tile_add(bg33_MarbleHeroes, 96, 256 + s, 32, 32, levelWidth - 64, levelHeight - 32, 2900);
        instance_create(levelWidth - 32, levelHeight - 64, obj);
        tile_add(bg33_MarbleHeroes, 96, 256 + s, 32, 32, levelWidth - 32, levelHeight - 64, 2900);
        instance_create(levelWidth - 32, levelHeight - 32, obj);
        tile_add(bg33_MarbleHeroes, 96, 256 + s, 32, 32, levelWidth - 32, levelHeight - 32, 2900);
        tile_add(bg33_MarbleHeroes, 80, 224 + s, 16, 16, levelWidth - 80, levelHeight - 80, 2900);
    }
    
    if (terrainSE == TERRAIN_WALL)
    {
        instance_create(levelWidth - 64, levelHeight / 2, o33_WallLeftTall);
        instance_create(levelWidth - 64, (levelHeight / 2) + ATOM_HEIGHT, o33_WallLeftTall);
        var i = levelHeight / 2;
        
        while (i < levelHeight)
        {
            var alt = (i / 16) % 2;
            alt *= 16;
            tile_add(bg33_MarbleHeroes, 96 + c, 96 + alt, 32, 16, levelWidth - 32, i, 2900);
            tile_add(bg33_MarbleHeroes, 160 + c, 96 + alt, 32, 16, levelWidth - 64, i, 2900);
            i += 16;
        }
        
        instance_create(levelWidth / 2, levelHeight - 64, o33_WallUpWide);
        instance_create((levelWidth / 2) + ATOM_WIDTH, levelHeight - 64, o33_WallUpWide);
        i = levelWidth / 2;
        
        while (i < levelWidth)
        {
            var alt = (i / 16) % 2;
            alt *= 16;
            tile_add(bg33_MarbleHeroes, 96 + c + alt, 96, 16, 32, i, levelHeight - 32, 2900);
            tile_add(bg33_MarbleHeroes, 96 + c + alt, 160, 16, 32, i, levelHeight - 64, 2900);
            i += 16;
        }
        
        if (terrainNE != TERRAIN_WALL)
        {
            instance_create(levelWidth - 32, (levelHeight / 2) - 32, o33_WallUp);
            instance_create(levelWidth - 64, (levelHeight / 2) - 32, o33_WallUpLeft);
            tile_add(bg33_MarbleHeroes, 96 + c, 160, 32, 32, levelWidth - 32, (levelHeight / 2) - 32, 2900);
            tile_add(bg33_MarbleHeroes, 128 + c, 128, 32, 32, levelWidth - 64, (levelHeight / 2) - 32, 2900);
        }
        
        if (terrainSW != TERRAIN_WALL)
        {
            instance_create((levelWidth / 2) - 32, levelHeight - 32, o33_WallLeft);
            instance_create((levelWidth / 2) - 32, levelHeight - 64, o33_WallUpLeft);
            tile_add(bg33_MarbleHeroes, 160 + c, 96, 32, 32, (levelWidth / 2) - 32, levelHeight - 32, 2900);
            tile_add(bg33_MarbleHeroes, 128 + c, 128, 32, 32, (levelWidth / 2) - 32, levelHeight - 64, 2900);
        }
        
        instance_create(levelWidth - 96, levelHeight - 96, o33_WallUpLeft);
        tile_add(bg33_MarbleHeroes, 96 + c, 96, 32, 32, levelWidth - 64, levelHeight - 64, 2000);
        tile_add(bg33_MarbleHeroes, 128 + c, 160, 32, 32, levelWidth - 96, levelHeight - 64, 2000);
        tile_add(bg33_MarbleHeroes, 128 + c, 160, 32, 32, levelWidth - 64, levelHeight - 96, 2000);
        tile_add(bg33_MarbleHeroes, 128 + c, 128, 32, 32, levelWidth - 96, levelHeight - 96, 2000);
        tile_add(bg33_MarbleHeroes, 96 + c, 96, 32, 32, levelWidth - 32, levelHeight - 32, 2000);
        tile_add(bg33_MarbleHeroes, 96 + c, 96, 32, 32, levelWidth - 64, levelHeight - 32, 2000);
        tile_add(bg33_MarbleHeroes, 96 + c, 96, 32, 32, levelWidth - 32, levelHeight - 64, 2000);
    }
    
    room_width = levelWidth;
    room_height = levelHeight;
}
