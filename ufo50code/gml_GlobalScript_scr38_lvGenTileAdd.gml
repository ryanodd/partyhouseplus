function scr38_lvGenTileAdd(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7)
{
    var _layer;
    
    if (arg7 == 90)
        _layer = global.g38_bg_front;
    else if (arg7 == 95)
        _layer = global.g38_bg_mid;
    else
        _layer = global.g38_bg_back;
    
    layer_tile_create(_layer, arg5, arg6, arg0, arg1, arg2, arg3, arg4);
}
