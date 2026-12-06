if (!verify(o41_Game))
    exit;

if (o41_Game.smallY == 1331 && o41_Game.smallX >= 1160 && o41_Game.smallX <= 1224)
{
    if (o41_Game.lampOn && !o41_Game.microInterior)
        microBGColor = 27;
}

if (!o41_Game.lampOn && scr41_InAtom(1, 1))
    microBGColor = 24;

if (o41_Game.microInterior)
{
    microBGColor = 24;
    
    if (instance_number(o41_DoorMicro) > 0)
        o41_Game.microInteriorDepth = 0;
    
    if (microMapLeft == MICROMAP_PIT || microMapLeft == MICROMAP_END)
        microMapLeft = MICROMAP_WALL;
    
    if (microMapRight == MICROMAP_PIT || microMapRight == MICROMAP_END)
        microMapRight = MICROMAP_WALL;
    
    if (o41_Game.microInteriorDepth <= -6)
        microMapLeft = MICROMAP_WALL;
    
    if (o41_Game.microInteriorDepth >= 6)
        microMapRight = MICROMAP_WALL;
}

scr41_SetMicroSeed(7);

if (microColorTotal > 1 || microColors[0] != microBGColor)
{
    for (var i = 0; i < 8; i++)
    {
        for (var j = 0; j < 3; j++)
        {
            if (j > 0 && microColorTotal == 1)
                continue;
            
            while (microPattern[i][j] == microBGColor)
                microPattern[i][j] = microColors[scrIRandom(microColorTotal - 1)];
            
            while (microPatternCeil[i][j] == microBGColor)
                microPatternCeil[i][j] = microColors[scrIRandom(microColorTotal - 1)];
        }
    }
}

if (!o41_Game.microInterior)
{
    smoothPalette = global.palette;
}
else
{
    smoothPalette[0] = global.palette[8];
    smoothPalette[1] = global.palette[16];
    smoothPalette[2] = global.palette[10];
    smoothPalette[3] = global.palette[27];
    smoothPalette[4] = global.palette[5];
    smoothPalette[5] = global.palette[21];
    smoothPalette[6] = global.palette[22];
    smoothPalette[7] = global.palette[15];
    smoothPalette[8] = global.palette[16];
    smoothPalette[9] = global.palette[17];
    smoothPalette[10] = global.palette[18];
    smoothPalette[11] = global.palette[20];
    smoothPalette[12] = global.palette[11];
    smoothPalette[13] = global.palette[21];
    smoothPalette[14] = global.palette[22];
    smoothPalette[15] = global.palette[23];
    smoothPalette[16] = global.palette[29];
    smoothPalette[17] = global.palette[25];
    smoothPalette[18] = global.palette[25];
    smoothPalette[19] = global.palette[28];
    smoothPalette[20] = global.palette[28];
    smoothPalette[21] = global.palette[29];
    smoothPalette[22] = global.palette[30];
    smoothPalette[23] = global.palette[25];
    smoothPalette[24] = global.palette[24];
    smoothPalette[25] = global.palette[24];
    smoothPalette[26] = global.palette[25];
    smoothPalette[27] = global.palette[25];
    smoothPalette[28] = global.palette[24];
    smoothPalette[29] = global.palette[24];
    smoothPalette[30] = global.palette[24];
    smoothPalette[31] = global.palette[30];
}

var tileY = floor(microBGColor / 8);
var tileX = microBGColor - (8 * tileY);

for (var i = 0; i < room_width; i += 64)
{
    for (var j = 0; j < room_height; j += 64)
        tile_add(bg41_InfinitesimalMicroTilesBG, tileX * 64, tileY * 64, 64, 64, i, j, 2000);
}

__background_set_colour(global.palette[microBGColor]);
var bgSource;

if (!o41_Game.microInterior)
    bgSource = bg41_InfinitesimalMicroTiles;
else
    bgSource = bg41_InfinitesimalMicroTilesDarker;

for (var h = 0; h < 3; h++)
{
    for (var i = 0; i < 8; i++)
    {
        for (var j = 0; j < 3; j++)
        {
            var col = microPattern[i][j];
            tileY = floor(col / 8);
            tileX = col - (8 * tileY);
            var placeX = (h * 512) + (i * 64);
            
            if (placeX == 0 && microMapLeft == MICROMAP_PIT && o41_Game.microAdvanceDirection != 1)
                continue;
            
            if (placeX == (room_width - 64) && microMapRight == MICROMAP_PIT && o41_Game.microAdvanceDirection != -1)
                continue;
            
            if (j == 0)
                tile_add(bgSource, tileX * 64, tileY * 64, 64, 16, placeX, 480, 1000);
            
            if (j == 1)
                tile_add(bgSource, tileX * 64, tileY * 64, 64, 48, placeX, 496, 1000);
            
            if (j == 2)
                tile_add(bgSource, tileX * 64, tileY * 64, 64, 32, placeX, 544, 1000);
        }
    }
}

var floorStart;

if (microMapLeft == MICROMAP_PIT && !o41_Game.microInterior && o41_Game.microAdvanceDirection != 1)
    floorStart = 64;
else
    floorStart = 0;

var floorEnd;

if (microMapRight == MICROMAP_PIT && !o41_Game.microInterior && o41_Game.microAdvanceDirection != -1)
    floorEnd = room_width - 64 - 192;
else
    floorEnd = room_width - 192;

for (var i = floorStart; i < floorEnd; i += 192)
    instance_create(i, 480, o41_WallWider);

instance_create(floorEnd, 480, o41_WallWider);

if (o41_Game.smallY == 899 && o41_Game.smallX >= 4712 && o41_Game.smallX <= 5464)
{
    for (var i = 0; i < room_width; i += 16)
    {
        if (i <= 48 && o41_Game.smallX == 4712)
            continue;
        
        if (i >= (room_width - 64) && o41_Game.smallX == 5464)
            continue;
        
        tile_add(bg41_Paul, 112, 240, 16, 16, i, 480, -10);
    }
    
    for (var i = 0; i < room_width; i += 16)
    {
        for (var j = 496; j < room_height; j += 16)
        {
            if (i <= 48 && o41_Game.smallX == 4712)
                continue;
            
            if (i >= (room_width - 64) && o41_Game.smallX == 5464)
                continue;
            
            tile_add(bg41_Paul, 112, 256, 16, 16, i, j, -10);
        }
    }
}

if ((o41_Game.microInterior && o41_Game.shrinkZone != SHRINK_ROOM_AUTO) || o41_Game.microMapCeiling)
{
    if (o41_Game.microInterior)
        bgSource = bg41_InfinitesimalMicroTilesDarker;
    else
        bgSource = bg41_InfinitesimalMicroTiles;
    
    for (var h = 0; h < 3; h++)
    {
        for (var i = 0; i < 8; i++)
        {
            for (var j = 0; j < 3; j++)
            {
                var col;
                
                if (!o41_Game.microMapCeiling)
                    col = microPattern[i][j];
                else
                    col = microPatternCeil[i][j];
                
                tileY = floor(col / 8);
                tileX = col - (8 * tileY);
                var placeX = (h * 512) + (i * 64);
                
                if (j == 0)
                {
                    tile_add(bgSource, tileX * 64, tileY * 64, 64, 48, placeX, 80, 1000);
                    
                    if (!levelPlan)
                        tile_add(bgSource, tileX * 64, tileY * 64, 64, 16, placeX, 208, 1000);
                }
                
                if (j == 1)
                {
                    tile_add(bgSource, tileX * 64, tileY * 64, 64, 32, placeX, 48, 1000);
                    
                    if (!levelPlan)
                        tile_add(bgSource, tileX * 64, tileY * 64, 64, 48, placeX, 160, 1000);
                }
                
                if (j == 2)
                {
                    tile_add(bgSource, tileX * 64, tileY * 64, 64, 48, placeX, 0, 1000);
                    
                    if (!levelPlan)
                        tile_add(bgSource, tileX * 64, tileY * 64, 64, 32, placeX, 128, 1000);
                }
            }
        }
    }
    
    var ceilStart = 0;
    var ceilEnd = room_width - 192;
    
    if (!levelPlan)
        ceilHeight = 192;
    else
        ceilHeight = 96;
    
    for (var i = ceilStart; i < ceilEnd; i += 192)
        instance_create(i, ceilHeight, o41_WallWider);
    
    instance_create(ceilEnd, ceilHeight, o41_WallWider);
}
else
{
    ceilHeight = 0;
}

if (o41_Game.microMapCeiling)
{
    var ceilStart = 0;
    var ceilEnd = room_width;
    
    if (!levelPlan)
        ceilHeight = 192;
    else
        ceilHeight = 96;
    
    for (var i = ceilStart; i < ceilEnd; i += 32)
    {
        instance_create(i, ceilHeight + 32, o41_BlockBig);
        instance_create(i, ceilHeight + 64, o41_BlockBig);
        var getWall = collision_rectangle(i, ceilHeight + 96, i + 31, ceilHeight + 96 + 31, oJPlat___Wall, 0, 0);
        
        with (getWall)
            instance_destroy();
        
        var getPlat = collision_rectangle(i, ceilHeight + 96, i + 31, ceilHeight + 96 + 31, oJPlat____Floor, 0, 0);
        
        with (getPlat)
            instance_destroy();
        
        getWall = collision_rectangle(i, ceilHeight + 128, i + 31, ceilHeight + 128 + 31, oJPlat___Wall, 0, 0);
        
        with (getWall)
            instance_destroy();
        
        getPlat = collision_rectangle(i, ceilHeight + 128, i + 31, ceilHeight + 128 + 31, oJPlat____Floor, 0, 0);
        
        with (getPlat)
            instance_destroy();
    }
}

if (microMapRight == MICROMAP_WALL)
{
    with (o41_BlockBig)
    {
        if (x >= (room_width - 48))
            instance_destroy();
    }
    
    with (o41_BlockMicro)
    {
        if (x >= (room_width - 32))
            instance_destroy();
    }
    
    with (o41_PlatformMicro)
    {
        if (x >= (room_width - 32))
            instance_destroy();
    }
    
    var wallYstart;
    
    if (!o41_Game.microInterior)
        wallYstart = 0;
    else if (!levelPlan)
        wallYstart = 224;
    else
        wallYstart = 128;
    
    for (var i = wallYstart; i <= (room_height - 128); i += 32)
    {
        var w = instance_create(room_width - 32, i, o41_BlockBigInvincible);
        
        with (w)
            image_index = other.microMapRightColor;
    }
}

if (microMapLeft == MICROMAP_WALL)
{
    with (o41_BlockBig)
    {
        if (x <= 16)
            instance_destroy();
    }
    
    with (o41_BlockMicro)
    {
        if (x <= 16)
            instance_destroy();
    }
    
    with (o41_PlatformMicro)
    {
        if (x <= 16)
            instance_destroy();
    }
    
    var wallYstart;
    
    if (!o41_Game.microInterior)
        wallYstart = 0;
    else if (!levelPlan)
        wallYstart = 224;
    else
        wallYstart = 128;
    
    for (var i = wallYstart; i <= (room_height - 128); i += 32)
    {
        var w = instance_create(0, i, o41_BlockBigInvincible);
        
        with (w)
        {
            image_index = other.microMapLeftColor;
            image_xscale = -1;
            x += 32;
        }
    }
}

if (microMapLeft == MICROMAP_PIT && o41_Game.microAdvanceDirection != 1)
{
    with (oJPlat___Wall)
    {
        if (x <= 48)
            instance_destroy();
    }
    
    with (o41_PlatformMicro)
    {
        if (x < 32)
            instance_destroy();
    }
    
    for (var i = 480; i <= (room_height - 32); i += 32)
    {
        var w = instance_create(32, i, o41_BlockBig);
        w.image_index = microColors[scrIRandom(microColorTotal - 1)];
        w.hp = 99999;
    }
}

if (microMapRight == MICROMAP_PIT && o41_Game.microAdvanceDirection != -1)
{
    with (oJPlat___Wall)
    {
        if (x >= (room_width - 64))
            instance_destroy();
    }
    
    with (o41_PlatformMicro)
    {
        if (x > (room_width - 64))
            instance_destroy();
    }
    
    for (var i = 480; i <= (room_height - 32); i += 32)
    {
        var w = instance_create(room_width - 64, i, o41_BlockBig);
        w.image_index = microColors[scrIRandom(microColorTotal - 1)];
        w.hp = 99999;
    }
}

if (o41_Game.smallY <= 899 && o41_Game.smallX == 5144)
{
    for (var j = 0; j < 480; j += 16)
    {
        tile_add(bg41_Paul, 112, 256, 16, 16, 0, j, -10);
        tile_add(bg41_Paul, 96, 272, 16, 16, 16, j, -10);
    }
}
