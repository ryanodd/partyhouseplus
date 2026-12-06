for (var k = DUNGEON_START_ROW; k <= DUNGEON_END_ROW; k++)
{
    var h = DUNGEON_START_COL;
    var floorTheme = theme[h][k].floors;
    
    for (var i = 0; i < ATOM_WIDTH_TILE; i++)
    {
        for (var j = 0; j < ATOM_HEIGHT_TILE; j++)
        {
            var r = scrChoose(0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4);
            tile_add(bg48_Zoldath, TILE_DIM * floorTheme, TILE_DIM * r, TILE_DIM, TILE_DIM, (h * ATOM_WIDTH_PIX) + (TILE_DIM * i), (k * ATOM_HEIGHT_PIX) + (TILE_DIM * j), BG_DEPTH);
        }
    }
    
    for (var j = 0; j < ATOM_HEIGHT_TILE; j++)
    {
        var xPos = (h * ATOM_WIDTH_PIX) - TILE_DIM;
        var yPos = (k * ATOM_HEIGHT_PIX) + (TILE_DIM * j);
        var wall = instance_create(xPos, yPos, o48_Wall);
        wall.image_index = 1;
        tile_add(bg48_Zoldath, TILE_DIM * floorTheme, 0, TILE_DIM, TILE_DIM, xPos, yPos, BG_DEPTH);
    }
    
    for (var j = 0; j < ATOM_HEIGHT_TILE; j++)
    {
        var xPos = (h * ATOM_WIDTH_PIX) + ATOM_WIDTH_PIX;
        var yPos = (k * ATOM_HEIGHT_PIX) + (TILE_DIM * j);
        var wall = instance_create(xPos, yPos, o48_Wall);
        wall.image_index = 1;
        tile_add(bg48_Zoldath, TILE_DIM * floorTheme, 0, TILE_DIM, TILE_DIM, xPos, yPos, BG_DEPTH);
    }
    
    if (k == DUNGEON_START_ROW)
    {
        for (var i = 0; i < ATOM_WIDTH_TILE; i++)
        {
            var xPos = (h * ATOM_WIDTH_PIX) + (TILE_DIM * i);
            var yPos = (k * ATOM_HEIGHT_PIX) - TILE_DIM;
            var wall = instance_create(xPos, yPos, o48_Wall);
            wall.image_index = 1;
            tile_add(bg48_Zoldath, TILE_DIM * floorTheme, 0, TILE_DIM, TILE_DIM, xPos, yPos, BG_DEPTH);
        }
    }
    
    if (k == DUNGEON_END_ROW)
    {
        for (var i = 0; i < ATOM_WIDTH_TILE; i++)
        {
            if (i != 4)
            {
                var xPos = (h * ATOM_WIDTH_PIX) + (TILE_DIM * i);
                var yPos = (k * ATOM_HEIGHT_PIX) + ATOM_HEIGHT_PIX;
                var wall = instance_create(xPos, yPos, o48_Wall);
                wall.image_index = 1;
                tile_add(bg48_Zoldath, TILE_DIM * floorTheme, 0, TILE_DIM, TILE_DIM, xPos, yPos, BG_DEPTH);
            }
        }
    }
    
    scr48_BuildAtom(h, k, false);
}

with (o48_Hazard)
    destroy_if_overlapping();

with (o48_Hole)
    initialize();
