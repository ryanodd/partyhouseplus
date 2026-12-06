function scr07_AddArea(arg0, arg1, arg2, arg3, arg4, arg5)
{
    ds_grid_set_region(areaGrid, arg1, arg2, (arg1 + arg3) - 1, (arg2 + arg4) - 1, arg0);
    trace("adding area...", arg1, arg2, arg3, arg4, ds_grid_get(areaGrid, arg1, arg2));
    
    if (verify(o07__Game.state) && o07__Game.state == UnknownEnum.Value_3)
        exit;
    
    var _tileOffsets;
    
    switch (arg5)
    {
        case 0:
            _tileOffsets[0] = 0;
            _tileOffsets[1] = 3;
            break;
        
        case 1:
            _tileOffsets[0] = 0;
            _tileOffsets[1] = 6;
            break;
        
        case 2:
            _tileOffsets[0] = 0;
            _tileOffsets[1] = 9;
            break;
        
        case 3:
            _tileOffsets[0] = 0;
            _tileOffsets[1] = 12;
            break;
        
        case 4:
            _tileOffsets[0] = 0;
            _tileOffsets[1] = 15;
            break;
        
        case 5:
            _tileOffsets[0] = 0;
            _tileOffsets[1] = 18;
            break;
        
        case 6:
            _tileOffsets[0] = 5;
            _tileOffsets[1] = 3;
            break;
        
        case 7:
            _tileOffsets[0] = 5;
            _tileOffsets[1] = 6;
            break;
        
        case 8:
            _tileOffsets[0] = 5;
            _tileOffsets[1] = 9;
            break;
        
        case 9:
            _tileOffsets[0] = 5;
            _tileOffsets[1] = 12;
            break;
        
        case 10:
            _tileOffsets[0] = 5;
            _tileOffsets[1] = 15;
            break;
        
        case 11:
            _tileOffsets[0] = 10;
            _tileOffsets[1] = 18;
            break;
        
        default:
            _tileOffsets[0] = 0;
            _tileOffsets[1] = 3;
            break;
    }
    
    tileSet[arg0] = _tileOffsets;
}

enum UnknownEnum
{
    Value_3 = 3
}
