if (!init)
    exit;

if (type == TYPE_CENTERED)
{
    if (stateCursed == 0)
    {
        draw_sprite(s38_npc0, img, camera_get_view_x(view_get_camera(0)) + 160, y + 32);
        
        for (var i = 0; i < 2; i++)
        {
            var ii = i;
            
            if (respondToSelection && selected)
                ii += 2;
            
            var _x = (camera_get_view_x(view_get_camera(0)) + 192) - (floor(chrNum[ii] * 0.5) * 8);
            var _y = y + 88 + (8 * i);
            draw_text(_x, _y, stPart[ii]);
        }
    }
}
else if (type == TYPE_SIDE)
{
    draw_sprite(s38_Pedestal, 0, x + 240, y + 176);
    draw_sprite(s38_npc1, img, x + 240, y + 64);
    
    for (var i = 0; i < 4; i++)
    {
        var _x = (x + 144) - (floor(chrNum[i] * 0.5) * 8);
        var _y = y + 72 + (8 * i);
        draw_text(_x, _y, stPart[i]);
    }
}

if (!selected)
{
    for (var i = 0; i < itemTot; i++)
    {
        if (item[i] >= 0)
        {
            var _x = x + xFirstItem + (48 * i);
            var _y = y + 128;
            
            if (price[i] != 0 && itemAvailable[i])
            {
                draw_sprite(s38_Coin, 0, _x - 4, _y - 4);
                draw_text(_x, _y - 8, stPrice[i]);
            }
            
            var _sprite;
            
            if (itemAvailable[i])
                _sprite = s38_Item;
            else
                _sprite = s38_ItemInactive;
            
            draw_sprite(_sprite, itemImg[item[i]], _x, _y);
        }
    }
}
