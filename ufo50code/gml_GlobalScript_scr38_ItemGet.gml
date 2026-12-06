function scr38_ItemGet(arg0)
{
    var _item = arg0;
    global.g38_itemBought[_item] = 1;
    
    if (_item == ITEM_FRIENDSHIP_BRACELET)
        scrWin(global.GARDEN_WIN);
    
    if (_item == ITEM_SCROLL)
        global.g38_item[_item] = min(global.g38_item[_item] + 1, 3);
    else
        global.g38_item[_item] = true;
    
    with (o38_Mas)
    {
        if (_item <= HUD_ITEMS_TOTAL)
            scrSfx(soundCollectItemEquipment, 80);
        else if (_item == ITEM_SCROLL)
            scrSfx(soundCollectItemScroll, 80);
        else if (_item == ITEM_KEY)
            scrSfx(soundCollectItemKey, 80);
        else if (_item == ITEM_HEALTH_EXTEND)
            scrSfx(soundCollectItemUpgrade, 80);
        else if (_item == ITEM_FUEL_EXTEND)
            scrSfx(soundCollectItemUpgrade, 80);
        else
            scrSfx(soundCollectItemResource, 80);
    }
    
    switch (_item)
    {
        case ITEM_LEGENDARY_ARMOR:
            with (o38_Ibell)
            {
                ssIbell = s38_IbellB;
                ssUp = s38_IbellUpB;
                ssDown = s38_IbellDownB;
                ssCrouch = s38_IbellCrouchB;
                ssHurt = s38_IbellHurtB;
                sprite_index = s38_IbellB;
            }
            
            with (o38_UfoParked)
                sprite_index = sUFOArmor;
            
            break;
        
        case ITEM_HEALTH_EXTEND:
            global.g38_livesMax += 2;
            global.g38_livesMax = min(global.g38_livesMax, 50);
            global.g38_lives += 2;
            global.g38_lives = min(global.g38_lives, global.g38_livesMax);
            global.g38_item[_item] = false;
            
            with (oPlayer)
            {
                with (instance_create(x, y - 12, o38_HPfloat))
                {
                    str = "+2";
                    col = global.palette[7];
                }
            }
            
            break;
        
        case ITEM_FUEL_EXTEND:
            global.g38_fuelMax += 200;
            global.g38_fuelMax = min(global.g38_fuelMax, 5000);
            scr38_ResourceGet(1, 200);
            global.g38_item[_item] = false;
            break;
        
        case ITEM_GUM_PACK:
            global.g38_lives = min(global.g38_lives + 5, global.g38_livesMax);
            global.g38_item[_item] = false;
            
            with (oPlayer)
            {
                with (instance_create(x, y - 12, o38_HPfloat))
                {
                    str = "+5";
                    col = global.palette[7];
                }
            }
            
            break;
        
        case ITEM_MONEY_BAG:
            scr38_ResourceGet(0, 200);
            global.g38_item[_item] = false;
            break;
        
        case ITEM_FUEL_REFILL_NORMAL:
            scr38_ResourceGet(1, 500);
            global.g38_item[_item] = false;
            break;
        
        case ITEM_FUEL_REFILL_BIG:
            scr38_ResourceGet(1, 1000);
            global.g38_item[_item] = false;
            break;
    }
    
    global.g38_hudItemCount = 0;
    
    for (var i = 0; i <= HUD_ITEMS_TOTAL; i++)
    {
        if (global.g38_item[i])
        {
            global.g38_hudItem[global.g38_hudItemCount] = i;
            global.g38_hudItemCount++;
        }
    }
}
