if (puzzleGrid != -1)
    ds_grid_destroy(puzzleGrid);

if (puzzleType == 0)
{
    interactName[0] = scrString("env_puzzle_wall_prompt");
    puzzleGrid = ds_grid_create(scrIRandomRange(3, 5), scrIRandomRange(3, 5));
    puzzleSolved = 0;
    gemPluck = -1;
    var _l = ds_list_create();
    var _k = 0;
    var _w = ds_grid_width(puzzleGrid);
    var _h = ds_grid_height(puzzleGrid);
    
    repeat (ceil(_w * _h))
    {
        repeat (scrChoose(2, 3))
            ds_list_add(_l, _k % 5);
        
        _k++;
        
        if (ds_list_size(_l) > (_w * _h))
            break;
    }
    
    _k = 0;
    
    if (scrChoose(0, 1))
    {
        for (var xx = 0; xx < _w; xx++)
        {
            for (var yy = 0; yy < _h; yy++)
                ds_grid_set(puzzleGrid, xx, yy, ds_list_find_value(_l, _k++));
        }
    }
    else
    {
        for (var yy = 0; yy < _h; yy++)
        {
            for (var xx = 0; xx < _w; xx++)
                ds_grid_set(puzzleGrid, xx, yy, ds_list_find_value(_l, _k++));
        }
    }
    
    ds_list_destroy(_l);
}
else if (puzzleType == 1)
{
}
else if (puzzleType == 2)
{
    switch (puzzleId)
    {
        case 0:
            interactName[0] = scrString("item_ruby");
            break;
        
        case 1:
            interactName[0] = scrString("item_emerald");
            break;
        
        case 2:
            interactName[0] = scrString("item_sapphire");
            break;
    }
}
