if (setpieceState == 7 && !instance_exists(o35_eAbyssLord))
{
    with (o35_Game)
        scrSfx(soundEncounter, 80);
    
    o35_Game.gameState = UnknownEnum.Value_1;
    var _playerObj = instance_create(camera_get_view_x(view_get_camera(0)) + 193, camera_get_view_y(view_get_camera(0)) + 216 + 48, o35_Player);
    var _enemyObj = instance_create(camera_get_view_x(view_get_camera(0)) + 112 + 80, (camera_get_view_y(view_get_camera(0)) + 216) - 64, o35_eAbyssLord);
    _enemyObj.state = UnknownEnum.Value_m1;
    _enemyObj.inForeground = true;
    _enemyObj.depth = 10 - (mask_index == s35_eBoxSmall);
    scrTransition(17, 20, 16777215, 10, true);
}

enum UnknownEnum
{
    Value_m1 = -1,
    Value_1 = 1
}
