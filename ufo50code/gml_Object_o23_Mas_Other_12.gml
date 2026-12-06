if (!ds_exists(dsScore, ds_type_grid))
    exit;

for (var i = 0; i < 8; i++)
{
    var n = ds_grid_get(dsScore, ST_CONTESTANT_ID, i);
    var _offset = 0;
    
    if (n == 0)
        _offset = -0.2;
    else if (global.numPlayers == 2 && n == 1)
        _offset = -0.1;
    else
        _offset = -(n * 0.01);
    
    ds_grid_add(dsScore, ST_SCORE, i, _offset);
}

ds_grid_sort(dsScore, ST_SCORE, true);
