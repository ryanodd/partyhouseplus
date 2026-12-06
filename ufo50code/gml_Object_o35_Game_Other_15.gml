var _inv = ds_map_find_value(myInventory, "ITEM_LIST");
var _level = throneSit.levelList;
var _box_y = min(camera_get_view_y(view_get_camera(0)) + 49 + (10 * interactSelect) + (10 * inventorySelect), (camera_get_view_y(view_get_camera(0)) + 216) - 60);
var _s = scrString("throne_stat_upgrade_str");
var _c = scrString("throne_stat_upgrade_con");
var _m = scrString("throne_stat_upgrade_mag");

switch (ds_list_find_value(_level, inventorySelect))
{
    case _s:
        statSTR += 1;
        scrDrawTextBoxStringFormat(camera_get_view_x(view_get_camera(0)) + 96, camera_get_view_y(view_get_camera(0)), 176, -1, -10, "throne_stat_upgrade_str_message", statSTR);
        break;
    
    case _c:
        statCON += 1;
        stamMax += 5;
        stam = stamMax;
        
        if (((statCON - 2) % 3) == 0)
        {
            hpMax += 2;
            hp += 2;
        }
        
        scrDrawTextBoxStringFormat(camera_get_view_x(view_get_camera(0)) + 96, camera_get_view_y(view_get_camera(0)), 176, -1, -10, "throne_stat_upgrade_con_message", statCON);
        break;
    
    case _m:
        statWIS += 1;
        mpMax += 5;
        mp = mpMax;
        scrDrawTextBoxStringFormat(camera_get_view_x(view_get_camera(0)) + 96, camera_get_view_y(view_get_camera(0)), 176, -1, -10, "throne_stat_upgrade_mag_message", statWIS);
        break;
}

if (statSTR == 8 || statCON == 8 || statWIS == 8)
    scrWin(global.GARDEN_WIN);

with (throneSit)
{
    sitPoints--;
    
    if (sitPoints == 0)
    {
        with (o35_Game)
            stateBGM = 0;
        
        o35_Game.gameState = UnknownEnum.Value_0;
        var _onThrone = ox == o35_Game.pX && oy == o35_Game.pY;
        
        if (_onThrone)
            scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)) + 47, 240, -1, -10, "throne_destroy");
    }
}

enum UnknownEnum
{
    Value_0
}
