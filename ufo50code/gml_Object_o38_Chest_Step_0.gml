if (state == 1)
{
    var ddist = point_distance(xs[0], ys[0], xx[0] + 8, yy + 8);
    
    if (ddist < 1)
    {
        var _item;
        
        if (global.g38_lives < global.g38_livesMax)
            _item[0] = ITEM_GUM_PACK;
        else
            _item[0] = ITEM_HEALTH_EXTEND;
        
        if (_item[0] == ITEM_GUM_PACK)
            _item[1] = scrChoose(ITEM_HEALTH_EXTEND, ITEM_FUEL_EXTEND);
        else
            _item[1] = scrChoose(ITEM_MONEY_BAG, ITEM_FUEL_EXTEND, treasure[global.g38_level]);
        
        if (_item[1] == treasure[global.g38_level])
            _item[2] = scrChoose(ITEM_MONEY_BAG, ITEM_FUEL_REFILL_NORMAL, ITEM_FUEL_EXTEND);
        else
            _item[2] = treasure[global.g38_level];
        
        for (var i = 0; i < 3; i++)
        {
            var itemSpawn = instance_create(xx[i], yy, o38_Item);
            itemSpawn.num = _item[i];
            itemSpawn.image_index = itemImg[_item[i]];
            itemSpawn.active = true;
            
            if (global.g38_item[_item[i]])
            {
                itemSpawn.active = false;
                itemSpawn.sprite_index = s38_ItemInactive;
            }
        }
        
        state++;
    }
    else
    {
        if (spd < 6)
            spd = min(spd * 1.2, 6, ddist * 0.6);
        
        for (var i = 0; i < 3; i++)
        {
            xs[i] += lengthdir_x(spd, dir[i]);
            ys[i] += lengthdir_y(spd, dir[i]);
        }
    }
}
