function scrSaveNotification(arg0)
{
    var _currIcon = -1;
    
    with (oSaveIcon)
        _currIcon = type;
    
    if (arg0 == 0 && _currIcon > 0)
        exit;
    
    if (arg0 == global.GOLD_WIN && _currIcon == global.CHERRY_WIN)
        exit;
    
    if (arg0 == global.GOLD_WIN && _currIcon == global.CHERRY_WIN_FAST)
        exit;
    
    if (arg0 == global.GOLD_WIN_FAST && _currIcon == global.CHERRY_WIN)
        exit;
    
    if (arg0 == global.GOLD_WIN_FAST && _currIcon == global.CHERRY_WIN_FAST)
        exit;
    
    with (oSaveIcon)
        instance_destroy();
    
    var _saveIcon = instance_create_depth((camera_get_view_x(view_get_camera(0)) + 384) - 16, (camera_get_view_y(view_get_camera(0)) + 216) - 16, 0, oSaveIcon);
    
    with (_saveIcon)
    {
        type = arg0;
        
        if (type == -1)
            sprite_index = sSaveIconNo;
        else if (type == 0)
            sprite_index = sSaveIcon;
        else if (type == global.GOLD_WIN)
            sprite_index = sSaveIconGold;
        else if (type == global.CHERRY_WIN)
            sprite_index = sSaveIconCherry;
        else if (type == global.GARDEN_WIN)
            sprite_index = sSaveIconGarden;
        else if (type == global.GOLD_WIN_FAST)
            sprite_index = sSaveIconGoldFast;
        else if (type == global.CHERRY_WIN_FAST)
            sprite_index = sSaveIconCherryFast;
        else if (type == global.GARDEN_WIN_FAST)
            sprite_index = sSaveIconGardenFast;
    }
}
