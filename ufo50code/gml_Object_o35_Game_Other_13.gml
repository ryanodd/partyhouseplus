var _interacted = false;
var _inv = ds_map_find_value(myInventory, "ITEM_LIST");
var __inv = ds_list_find_value(_inv, inventorySelect);
var _remove = false;
_interacted = scr35_ItemUse(__inv);

if (!_interacted)
    _interacted = scr35_ItemEquip(_inv, __inv);

if (!_interacted)
{
    var _traits = scr35_EquipmentTraits(__inv);
    var _str = scrStringFormatExt("inventory_popup_equip", 24, 3, _traits[0]);
    var _h = ceil(scrDrawTextBoxGetHeight(_str, 32, 10, 3) / 4) * 4;
    var _x = camera_get_view_x(view_get_camera(0)) + 88;
    var _y = camera_get_view_y(view_get_camera(0)) + 8;
    var _box_y = min(_y + _h + 16 + (10 * interactSelect) + (10 * inventorySelect), 156);
    scrDrawTextBoxEx(_x, _box_y, 202, scrDrawTextBoxGetHeight(_str, 32, 16, 3), -10, _str[0], _str[1], _str[2]);
}
