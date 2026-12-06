if (subState == 0)
{
    subState = 1;
    leftEdge = scr33_SelectMap(mapLayout);
}
else if (subState == 1)
{
    var nodeXspacing = NODE_X_SPACING;
    var nodeYspacing = NODE_Y_SPACING;
    var nodeXcenter = NODE_X_CENTER;
    var nodeYcenter = NODE_Y_CENTER;
    var nodeLeftX = NODE_LEFT_X;
    var nodeTopY = NODE_TOP_Y;
    var terXspacing = TER_X_SPACING;
    var terYspacing = TER_Y_SPACING;
    
    if (is_array(mapList))
    {
        if (!lvlMapFixed)
        {
            with (o33__MapObject)
                destroy = true;
            
            for (var i = 0; i < array_length(mapList); i++)
            {
                var obj = instance_create(mapList[i][MAP_X], mapList[i][MAP_Y], mapList[i][MAP_TYPE]);
                
                if (instance_exists(obj))
                {
                    obj.v1 = mapList[i][MAP_V1];
                    obj.v2 = mapList[i][MAP_V2];
                    obj.v3 = mapList[i][MAP_V3];
                    obj.v4 = mapList[i][MAP_V4];
                    obj.destroy = mapList[i][MAP_DESTROY];
                    obj.player = mapList[i][MAP_PLAYER];
                }
            }
        }
        else
        {
            for (var i = 0; i < array_length(mapList); i++)
            {
                with (o33__MapObject)
                {
                    if (x == other.mapList[i][other.MAP_X] && y == other.mapList[i][other.MAP_Y])
                    {
                        v1 = other.mapList[i][other.MAP_V1];
                        v2 = other.mapList[i][other.MAP_V2];
                        v3 = other.mapList[i][other.MAP_V3];
                        v4 = other.mapList[i][other.MAP_V4];
                        destroy = other.mapList[i][other.MAP_DESTROY];
                        player = other.mapList[i][other.MAP_PLAYER];
                    }
                }
            }
        }
    }
    
    for (var i = -1; i < (TER_X_NUM + 1); i++)
    {
        for (var j = -1; j < TER_Y_NUM; j++)
        {
            var xCoord = scr33_GetTerXCoord(i);
            var yCoord = scr33_GetTerYCoord(j);
            var currTile = tile_layer_find(2000, xCoord, yCoord);
            
            if (tile_exists(currTile))
            {
                var currLeftX = tile_get_left(currTile);
                var currTileType = (currLeftX - 224) / 16;
                var newTileType = ds_list_find_value(tileAssign, currTileType);
                var newLeftX = (newTileType * 16) + 224;
                
                for (var k = 0; k < NUM_TERRAIN; k++)
                {
                    if (ds_list_find_value(tileAssign, k) == currTileType)
                    {
                        tile_delete(currTile);
                        var variant = scrChoose(16, 32);
                        
                        if (newTileType == TERRAIN_WALL)
                        {
                            if (collision_rectangle(xCoord, yCoord, xCoord + 15, yCoord + 15, o33__MapObject, false, true) || collision_rectangle(xCoord, yCoord, xCoord + 15, yCoord + 15, o33_Castle, false, true))
                                variant = 32;
                            else
                                variant = 16;
                        }
                        
                        tile_add(bg33_MarbleHeroes, newLeftX, variant, 16, 16, xCoord, yCoord, 2000);
                    }
                }
            }
        }
    }
    
    with (o33_Node)
    {
        if (position_meeting(x + nodeXspacing + nodeXcenter, y + nodeYcenter, o33_Node))
        {
            var tile1 = tile_layer_find(2000, x + nodeXcenter, y);
            var tile2 = tile_layer_find(2000, x + nodeXcenter, y + terYspacing);
            
            if (tile_get_left(tile1) != tile_get_left(tile2))
                instance_create(x, y, o33_RoadEast);
        }
        
        if (position_meeting((x - nodeXspacing) + nodeXcenter, y + nodeYcenter, o33_Node))
        {
            var tile1 = tile_layer_find(2000, x, y);
            var tile2 = tile_layer_find(2000, x, y + terYspacing);
            
            if (tile_get_left(tile1) != tile_get_left(tile2))
                instance_create(x, y, o33_RoadWest);
        }
        
        if (position_meeting(x + nodeXcenter, (y - nodeYspacing) + nodeYcenter, o33_Node))
        {
            var tile1 = tile_layer_find(2000, x, y);
            var tile2 = tile_layer_find(2000, x + terXspacing, y);
            
            if (tile_get_left(tile1) != tile_get_left(tile2))
                instance_create(x, y, o33_RoadNorth);
        }
        
        if (position_meeting(x + nodeXcenter, y + nodeYspacing + nodeYcenter, o33_Node))
        {
            var tile1 = tile_layer_find(2000, x, y + nodeYcenter);
            var tile2 = tile_layer_find(2000, x + terXspacing, y + nodeYcenter);
            
            if (tile_get_left(tile1) != tile_get_left(tile2))
                instance_create(x, y, o33_RoadSouth);
        }
    }
    
    with (o33_General)
        instance_destroy();
    
    gen[1] = instance_create(generalX[1], generalY[1], o33_General);
    gen[1].player = 1;
    gen[2] = instance_create(generalX[2], generalY[2], o33_General);
    gen[2].player = 2;
    var halfway = (384 * mapLayout) + 152;
    
    with (o33_Castle)
    {
        if (x >= halfway)
            player = 2;
        
        var nodeUnder = instance_position(x + 16, y + 16, o33_Node);
        
        if (instance_exists(nodeUnder))
            nodeUnder.player = player;
    }
    
    with (o33_ThreatenPoint)
    {
        if ((x + 16) >= halfway)
            player = 2;
        else
            player = 1;
    }
    
    with (o33_ExtraTheatenPoint)
    {
        if ((x + 16) >= halfway)
            player = 2;
        else
            player = 1;
    }
    
    for (var i = 0; i < NODE_X_NUM; i++)
    {
        for (var j = 0; j < NODE_Y_NUM; j++)
        {
            var nodeUnder = instance_position(leftEdge + nodeLeftX + nodeXcenter + (nodeXspacing * i), nodeTopY + nodeYcenter + (nodeYspacing * j), o33_Node);
            
            if (instance_exists(nodeUnder))
                nodeUnder.player = nodeMap[i][j];
        }
    }
    
    if (winner > 0)
    {
        with (gen[winner])
        {
            var nodeUnder = instance_position(x + 16, y + 16, o33_Node);
            
            if (instance_exists(nodeUnder))
                nodeUnder.player = player;
        }
    }
    
    with (o33_RoadNorth)
    {
        var node1 = instance_position(x + nodeXcenter, y + nodeYcenter, o33_Node);
        var node2 = instance_position(x + nodeXcenter, (y + nodeYcenter) - nodeYspacing, o33_Node);
        
        if (instance_exists(node1) && instance_exists(node2))
        {
            if (node1.player == node2.player)
                player = node1.player;
        }
    }
    
    with (o33_RoadSouth)
    {
        var node1 = instance_position(x + nodeXcenter, y + nodeYcenter, o33_Node);
        var node2 = instance_position(x + nodeXcenter, y + nodeYcenter + nodeYspacing, o33_Node);
        
        if (instance_exists(node1) && instance_exists(node2))
        {
            if (node1.player == node2.player)
                player = node1.player;
        }
    }
    
    with (o33_RoadWest)
    {
        var node1 = instance_position(x + nodeXcenter, y + nodeYcenter, o33_Node);
        var node2 = instance_position((x + nodeXcenter) - nodeXspacing, y + nodeYcenter, o33_Node);
        
        if (instance_exists(node1) && instance_exists(node2))
        {
            if (node1.player == node2.player)
                player = node1.player;
        }
    }
    
    with (o33_RoadEast)
    {
        var node1 = instance_position(x + nodeXcenter, y + nodeYcenter, o33_Node);
        var node2 = instance_position(x + nodeXcenter + nodeXspacing, y + nodeYcenter, o33_Node);
        
        if (instance_exists(node1) && instance_exists(node2))
        {
            if (node1.player == node2.player)
                player = node1.player;
        }
    }
    
    futureState = STATE_MAP;
}
