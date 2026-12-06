var _inv = ds_map_find_value(myInventory, "ITEM_LIST");
var _box_y = min(camera_get_view_y(view_get_camera(0)) + 49 + (10 * interactSelect) + (10 * inventorySelect), (camera_get_view_y(view_get_camera(0)) + 216) - 60);
var _bad_well = false;

with (o35_iFountainFake)
{
    if (ox == other.pX && oy == other.pY)
        _bad_well = true;
}

switch (inventorySelect)
{
    case 0:
        if (!_bad_well)
        {
            scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 96, camera_get_view_y(view_get_camera(0)), 176, -1, -10, "wishwell_choice_1_dialog");
            statSTR -= 2;
            statWIS -= 2;
            statCON -= 2;
            
            with (instance_create(0, 0, o35_iThrone))
            {
                other.throneSit = id;
                sitPoints = 7;
            }
            
            gameState = UnknownEnum.Value_6;
            sitScene = 2;
        }
        else
        {
            scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 96, camera_get_view_y(view_get_camera(0)), 176, -1, -10, "wishwell_bad_choice_1_dialog");
            statSTR -= 2;
            statWIS -= 2;
            statCON -= 2;
            
            with (instance_create(0, 0, o35_iThrone))
            {
                other.throneSit = id;
                sitPoints = 3;
            }
            
            gameState = UnknownEnum.Value_6;
            sitScene = 2;
        }
        
        break;
    
    case 1:
        if (!_bad_well)
        {
            essence += 200;
            
            with (instance_create(0, 0, o35_DroppedItem))
            {
                ox = o35_Game.pX;
                oy = o35_Game.pY;
                itemIs = scrChoose(UnknownEnum.Value_5, UnknownEnum.Value_6, UnknownEnum.Value_9, UnknownEnum.Value_10);
                itemTraits = scr35_EquipmentTraits(itemIs);
                itemName = itemTraits[0];
                itemCount = 1;
                interactName[0] = scrStringFormat(scrString("item_take"), itemName);
            }
            
            with (instance_create(0, 0, o35_DroppedItem))
            {
                ox = o35_Game.pX;
                oy = o35_Game.pY;
                itemIs = scrChoose(UnknownEnum.Value_37, UnknownEnum.Value_38, UnknownEnum.Value_34, UnknownEnum.Value_50);
                itemTraits = scr35_EquipmentTraits(itemIs);
                itemName = itemTraits[0];
                itemCount = 1;
                interactName[0] = scrStringFormat(scrString("item_take"), itemName);
            }
            
            with (instance_create(0, 0, o35_DroppedItem))
            {
                ox = o35_Game.pX;
                oy = o35_Game.pY;
                itemIs = UnknownEnum.Value_40;
                itemTraits = scr35_EquipmentTraits(itemIs);
                itemName = itemTraits[0];
                itemCount = 20;
                interactName[0] = scrStringFormat(scrString("item_take"), itemName);
            }
            
            scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 96, camera_get_view_y(view_get_camera(0)), 176, -1, -10, "wishwell_choice_2_dialog");
        }
        else
        {
            gemCount = 1;
            essence = 0;
            scr35_PlayerHasItem(UnknownEnum.Value_40, -1, 1);
            
            with (o35_DroppedItem)
            {
                if (itemIs == UnknownEnum.Value_40)
                    instance_destroy();
            }
            
            scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 96, camera_get_view_y(view_get_camera(0)), 176, -1, -10, "wishwell_bad_choice_2_dialog");
        }
        
        break;
    
    case 2:
        if (!_bad_well)
        {
            isHonorable = 1;
            scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 96, camera_get_view_y(view_get_camera(0)), 176, -1, -10, "wishwell_choice_3_dialog");
            redKnightAngered = 0;
        }
        else
        {
            isHonorable = -1;
            scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 96, camera_get_view_y(view_get_camera(0)), 176, -1, -10, "wishwell_bad_choice_3_dialog");
        }
        
        break;
    
    case 3:
        if (!_bad_well)
        {
            scr35_PlayerHasItem(UnknownEnum.Value_11, -1, 1);
            scr35_PlayerHasItem(UnknownEnum.Value_12, 1, 1);
            scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 96, camera_get_view_y(view_get_camera(0)), 176, -1, -10, "wishwell_choice_4_dialog");
        }
        else
        {
            scr35_PlayerHasItem(UnknownEnum.Value_11, -1, 1);
            scr35_PlayerHasItem(UnknownEnum.Value_13, 1, 1);
            scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 96, camera_get_view_y(view_get_camera(0)), 176, -1, -10, "wishwell_bad_choice_4_dialog");
        }
        
        break;
}

with (o35_Game)
    stateBGM = 0;

if (o35_Game.gameState != UnknownEnum.Value_6)
    o35_Game.gameState = UnknownEnum.Value_0;

enum UnknownEnum
{
    Value_0,
    Value_5 = 5,
    Value_6,
    Value_9 = 9,
    Value_10,
    Value_11,
    Value_12,
    Value_13,
    Value_34 = 34,
    Value_37 = 37,
    Value_38,
    Value_40 = 40,
    Value_50 = 50
}
