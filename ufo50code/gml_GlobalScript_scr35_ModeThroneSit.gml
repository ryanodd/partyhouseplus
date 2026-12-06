function scr35_ModeThroneSit()
{
    if (instance_exists(oTextBox))
        return false;
    
    if (sitScene < 2)
        return false;
    
    if (stateBGM == 0)
    {
        with (o35_Game)
            mute(soundThroneActivate);
        
        scrBGM(bgm35_bless);
        stateBGM = 1;
    }
    
    scrGetInput(0);
    var _thr = throneSit.levelList;
    var _inventorySelectPrev = inventorySelect;
    
    if (pressUp)
        inventorySelect = max(inventorySelect - 1, 0);
    else if (pressDown)
        inventorySelect = min(inventorySelect + 1, ds_list_size(_thr) - 1);
    
    if (inventorySelect != _inventorySelectPrev)
    {
        with (o35_Game)
            scrSfx(soundUINav, 20);
    }
    
    if (fire2pressed)
    {
        with (o35_Game)
            scrSfx(soundUIStatUpgrade, 20);
        
        sitSceneLerp = 5;
        event_user(5);
    }
    else if (fire1pressed)
    {
        scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "throne_stuck");
    }
    
    return true;
}
