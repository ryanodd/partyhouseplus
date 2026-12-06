ds_list_sort(itemList, 1);

with (o35_Game)
{
    var _k = 0;
    
    for (var i = 0; i < (interactSelect + 1); i++)
    {
        var _obj = ds_list_find_value(interactList, i);
        
        if (_obj == other.id)
        {
            if (i > 0 && _obj == ds_list_find_value(interactList, i - 1))
                _k++;
        }
    }
    
    switch (_k)
    {
        case 0:
            if (ds_list_size(other.itemList) > 0)
            {
                with (o35_Game)
                    scrSfx(soundUISubmenuEnter, 20);
                
                shopWith = other.id;
                inventorySelect = 0;
                gameState = UnknownEnum.Value_5;
                stealing = false;
            }
            else
            {
                gameState = UnknownEnum.Value_0;
                scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, 48, -10, "crone_no_stock");
            }
            
            break;
        
        case 1:
            if (ds_list_size(other.itemList) > 0)
            {
                with (o35_Game)
                    scrSfx(soundUISubmenuEnter, 20);
                
                shopWith = other.id;
                inventorySelect = 0;
                gameState = UnknownEnum.Value_5;
                stealing = true;
            }
            else
            {
                gameState = UnknownEnum.Value_0;
                scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, 48, -10, "interaction_nothing");
            }
            
            break;
    }
}

used = true;

enum UnknownEnum
{
    Value_0,
    Value_5 = 5
}
