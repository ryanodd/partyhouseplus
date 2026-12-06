var h = OVERWORLD_START_COL - 1;

while (h <= (OVERWORLD_END_COL + 1))
{
    var k = OVERWORLD_START_ROW - 1;
    
    while (k <= (OVERWORLD_END_ROW + 1))
    {
        if (verify(atoms[h][k]))
        {
            if (!atoms[h][k].hole)
            {
                var floorTheme = theme[h][k].floors;
                
                for (var i = 0; i < ATOM_WIDTH_TILE; i++)
                {
                    for (var j = 0; j < ATOM_HEIGHT_TILE; j++)
                    {
                        var r = scrChoose(0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4);
                        tile_add(bg48_Zoldath, TILE_DIM * floorTheme, TILE_DIM * r, TILE_DIM, TILE_DIM, (h * ATOM_WIDTH_PIX) + (TILE_DIM * i), (k * ATOM_HEIGHT_PIX) + (TILE_DIM * j), BG_DEPTH);
                    }
                }
                
                var leftEdge = false;
                
                if (h <= OVERWORLD_START_COL)
                    leftEdge = true;
                
                if (verify(atoms[h - 1][k]))
                {
                    if (atoms[h - 1][k].hole)
                        leftEdge = true;
                }
                else
                {
                    leftEdge = true;
                }
                
                if (leftEdge)
                {
                    for (var j = 0; j < ATOM_HEIGHT_TILE; j++)
                    {
                        var xPos = (h * ATOM_WIDTH_PIX) - TILE_DIM;
                        var yPos = (k * ATOM_HEIGHT_PIX) + (TILE_DIM * j);
                        var wall = instance_create(xPos, yPos, o48_Mountain);
                        tile_add(bg48_Zoldath, TILE_DIM * floorTheme, 0, TILE_DIM, TILE_DIM, xPos, yPos, BG_DEPTH);
                        scr48_SimplifyTiles(xPos, yPos);
                    }
                }
                
                var rightEdge = false;
                
                if (h >= OVERWORLD_END_COL)
                    rightEdge = true;
                
                if (verify(atoms[h + 1][k]))
                {
                    if (atoms[h + 1][k].hole)
                        rightEdge = true;
                }
                else
                {
                    rightEdge = true;
                }
                
                if (rightEdge)
                {
                    for (var j = 0; j < ATOM_HEIGHT_TILE; j++)
                    {
                        var xPos = (h * ATOM_WIDTH_PIX) + ATOM_WIDTH_PIX;
                        var yPos = (k * ATOM_HEIGHT_PIX) + (TILE_DIM * j);
                        var wall = instance_create(xPos, yPos, o48_Mountain);
                        tile_add(bg48_Zoldath, TILE_DIM * floorTheme, 0, TILE_DIM, TILE_DIM, xPos, yPos, BG_DEPTH);
                        scr48_SimplifyTiles(xPos, yPos);
                    }
                }
                
                var topEdge = false;
                
                if (k <= OVERWORLD_START_ROW)
                    topEdge = true;
                
                if (verify(atoms[h][k - 1]))
                {
                    if (atoms[h][k - 1].hole)
                        topEdge = true;
                }
                else
                {
                    topEdge = true;
                }
                
                if (topEdge)
                {
                    for (var i = 0; i < ATOM_WIDTH_TILE; i++)
                    {
                        var xPos = (h * ATOM_WIDTH_PIX) + (TILE_DIM * i);
                        var yPos = (k * ATOM_HEIGHT_PIX) - TILE_DIM;
                        var wall = instance_create(xPos, yPos, o48_Mountain);
                        tile_add(bg48_Zoldath, TILE_DIM * floorTheme, 0, TILE_DIM, TILE_DIM, xPos, yPos, BG_DEPTH);
                        scr48_SimplifyTiles(xPos, yPos);
                    }
                }
                
                var botEdge = false;
                
                if (k >= OVERWORLD_END_ROW)
                    botEdge = true;
                
                if (verify(atoms[h][k + 1]))
                {
                    if (atoms[h][k + 1].hole)
                        botEdge = true;
                }
                else
                {
                    botEdge = true;
                }
                
                if (botEdge)
                {
                    for (var i = 0; i < ATOM_WIDTH_TILE; i++)
                    {
                        var xPos = (h * ATOM_WIDTH_PIX) + (TILE_DIM * i);
                        var yPos = (k * ATOM_HEIGHT_PIX) + ATOM_HEIGHT_PIX;
                        var wall = instance_create(xPos, yPos, o48_Mountain);
                        tile_add(bg48_Zoldath, TILE_DIM * floorTheme, 0, TILE_DIM, TILE_DIM, xPos, yPos, BG_DEPTH);
                        scr48_SimplifyTiles(xPos, yPos);
                    }
                }
                
                scr48_BuildAtom(h, k, false);
            }
            else
            {
                for (var i = 0; i < ATOM_WIDTH_TILE; i++)
                {
                    for (var j = 0; j < ATOM_HEIGHT_TILE; j++)
                    {
                        var xPos = (h * ATOM_WIDTH_PIX) + (TILE_DIM * i);
                        var yPos = (k * ATOM_HEIGHT_PIX) + (TILE_DIM * j);
                        var wall = instance_create(xPos, yPos, o48_Mountain);
                    }
                }
            }
        }
        
        k++;
    }
    
    h++;
}

h = OVERWORLD_START_COL - 1;

while (h <= (OVERWORLD_END_COL + 1))
{
    var k = OVERWORLD_START_ROW - 1;
    
    while (k <= (OVERWORLD_END_ROW + 1))
    {
        if (verify(atoms[h][k]))
        {
            if (!atoms[h][k].hole)
            {
                for (var i = 0; i < (ATOM_WIDTH_TILE * ATOM_HEIGHT_TILE); i++)
                {
                    var currAtom = atoms[h][k];
                    var obj = string_char_at(currAtom.map, i + 1);
                    var column = i - (floor(i / ATOM_WIDTH_TILE) * ATOM_WIDTH_TILE);
                    var xx = (h * ATOM_WIDTH_PIX) + (column * TILE_DIM);
                    var row = floor(i / ATOM_WIDTH_TILE);
                    var yy = (k * ATOM_HEIGHT_PIX) + (row * TILE_DIM);
                    
                    if (obj == ",")
                    {
                        var tree = -4;
                        
                        if (column == (ATOM_WIDTH_TILE - 1))
                            tree = instance_position(xx + (1.5 * TILE_DIM), yy + (0.5 * TILE_DIM), o48_Tree);
                        
                        if (column == 0)
                            tree = instance_position(xx - (0.5 * TILE_DIM), yy + (0.5 * TILE_DIM), o48_Tree);
                        
                        if (row == (ATOM_HEIGHT_TILE - 1))
                            tree = instance_position(xx + (0.5 * TILE_DIM), yy + (1.5 * TILE_DIM), o48_Tree);
                        
                        if (row == 0)
                            tree = instance_position(xx + (0.5 * TILE_DIM), yy - (0.5 * TILE_DIM), o48_Tree);
                        
                        with (tree)
                            instance_destroy();
                    }
                }
            }
        }
        
        k++;
    }
    
    h++;
}

with (o48_Hazard)
    destroy_if_overlapping();

with (o48_Hole)
    initialize();
