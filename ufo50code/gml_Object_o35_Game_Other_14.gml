var _inv = ds_map_find_value(myInventory, "ITEM_LIST");
var _buy = shopWith.itemList;
var _box_y = min(camera_get_view_y(view_get_camera(0)) + 49 + (10 * interactSelect) + (10 * inventorySelect), (camera_get_view_y(view_get_camera(0)) + 216) - 60);
var _itemcost = max(1, scr35_ItemCost(ds_list_find_value(_buy, inventorySelect)) - isHonorable);
var _gemcount = gemCount;

if (ds_list_size(_inv) < maxInventory)
{
    var _purchaseOkay = false;
    var _item = scr35_EquipmentTraits(ds_list_find_value(_buy, inventorySelect));
    
    if (_item != -1 && scr35_PlayerHasItem(UnknownEnum.Value_40, -1, _itemcost))
    {
        with (o35_Game)
            scrSfx(soundUIBuy, 50);
        
        _purchaseOkay = true;
    }
    else if (_item != -1 && stealing)
    {
        _purchaseOkay = true;
    }
    else
    {
        with (o35_Game)
            scrSfx(soundUINope, 50);
    }
    
    if (_purchaseOkay)
    {
        if (scr35_PlayerHasItem(real(ds_list_find_value(_buy, inventorySelect)), 1, 1))
        {
            ds_list_delete(_buy, inventorySelect);
            
            if (!stealing)
            {
                with (scrTextPopup(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 108, scrStringFormat(scrString("crone_buy"), _item[0]), 60))
                    depth = -10;
            }
            else
            {
                with (scrTextPopup(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 108, scrStringFormat(scrString("crone_steal"), _item[0]), 60))
                    depth = -10;
            }
        }
    }
    
    if (ds_list_size(_buy) <= 0)
    {
        gameState = UnknownEnum.Value_0;
        
        if (!stealing)
            scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "crone_no_stock");
    }
    else
    {
        inventorySelect = clamp(inventorySelect, 0, ds_list_size(_buy) - 1);
    }
}
else
{
    scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 80, camera_get_view_y(view_get_camera(0)) + 49 + (10 * inventorySelect), 152, -1, -10, "inventory_full");
}

enum UnknownEnum
{
    Value_0,
    Value_40 = 40
}
