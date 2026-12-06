contain_text = scrStringFormat(scrString("item_take_act"), itemName);
var _inv = ds_map_find_value(o35_Game.myInventory, "ITEM_LIST");

if (ds_list_size(_inv) < o35_Game.maxInventory || ((itemIs == UnknownEnum.Value_39 || itemIs == UnknownEnum.Value_40) && scr35_PlayerHasItem(itemIs)))
{
    with (o35_Game)
        scrSfx(soundItemPickup, 50);
    
    switch (itemIs)
    {
        case UnknownEnum.Value_40:
        case UnknownEnum.Value_39:
            if (scr35_PlayerHasItem(itemIs, 1, itemCount))
                instance_destroy();
            
            break;
        
        default:
            if (scr35_PlayerHasItem(itemIs, 1, 1))
                instance_destroy();
            
            break;
    }
}
else
{
    scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "inventory_full");
}

used = true;

enum UnknownEnum
{
    Value_39 = 39,
    Value_40
}
