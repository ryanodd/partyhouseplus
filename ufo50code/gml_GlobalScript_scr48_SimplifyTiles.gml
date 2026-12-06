function scr48_SimplifyTiles(arg0, arg1)
{
    var tempTile = tile_layer_find(BG_DEPTH, arg0 + (0.5 * TILE_DIM), arg1 + (0.5 * TILE_DIM));
    
    if (tile_exists(tempTile))
    {
        var tileLeft = tile_get_left(tempTile);
        tile_delete(tempTile);
        tile_add(bg48_Zoldath, tileLeft, 0, TILE_DIM, TILE_DIM, arg0, arg1, BG_DEPTH);
    }
    
    tempTile = tile_layer_find(BG_DEPTH, arg0 + (0.5 * TILE_DIM), arg1 + (1.5 * TILE_DIM));
    
    if (tile_exists(tempTile))
    {
        var tileLeft = tile_get_left(tempTile);
        tile_delete(tempTile);
        tile_add(bg48_Zoldath, tileLeft, 0, TILE_DIM, TILE_DIM, arg0, arg1 + TILE_DIM, BG_DEPTH);
    }
}
