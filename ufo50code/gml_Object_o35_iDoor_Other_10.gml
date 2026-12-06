var _hasKey = false;

if (locked)
{
    _hasKey = scr35_PlayerHasItem(UnknownEnum.Value_39, -1, 1);
    
    if (_hasKey)
    {
        with (o35_Game)
            scrSfx(soundDoorUnlock, 50);
        
        o35_Game.map[ox][oy] = "4";
        scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "env_door_unlock");
        locked = false;
        interactName[0] = scrString("env_door_open_prompt");
    }
    else
    {
        scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "env_door_nokey");
    }
}
else if (open)
{
    with (o35_Game)
        scrSfx(soundDoorClose, 50);
    
    o35_Game.map[ox][oy] = "4";
    scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "env_door_close");
    open = false;
    interactName[0] = scrString("env_door_open_prompt");
}
else
{
    with (o35_Game)
        scrSfx(soundDoorOpen, 50);
    
    o35_Game.map[ox][oy] = "8";
    scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "env_door_open");
    open = true;
    interactName[0] = scrString("env_door_close_prompt");
}

used = true;

enum UnknownEnum
{
    Value_39 = 39
}
