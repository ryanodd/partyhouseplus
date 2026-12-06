if (!instance_exists(oGame))
    exit;

var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));

if ((state == 0 || state == -99) && instance_exists(o15_Player))
{
    draw_text((_xv + 384) - 32, _yv + 8, scrStringLimit("coin", 4));
    scrSetFont(global.fontTallBG);
    
    if (coins < 10)
        draw_text((_xv + 384) - 24, _yv + 16, "0" + string(coins));
    else
        draw_text((_xv + 384) - 24, _yv + 16, string(coins));
    
    scrSetFont(global.fontDefault);
    
    if (key1)
        draw_sprite(s15_Keys, 0, (_xv + 384) - 16, _yv + 32 + 16);
    
    if (key2)
        draw_sprite(s15_Keys, 1, (_xv + 384) - 16, _yv + 32 + 16 + 16);
    
    if (key3)
        draw_sprite(s15_Keys, 2, (_xv + 384) - 16, _yv + 32 + 16 + 16 + 16);
    
    var n = 0;
    
    if (iRecov > 0)
    {
        draw_sprite(s15_ShopHUD, 0, (_xv + 384) - 24, (_yv + 216) - 24 - (n * 8));
        draw_text(((_xv + 384) - 24) + 8, (_yv + 216) - 24 - (n * 8), string(iRecov));
        n++;
    }
    
    if (iGun > 0)
    {
        draw_sprite(s15_ShopHUD, 1, (_xv + 384) - 24, (_yv + 216) - 24 - (n * 8));
        draw_text(((_xv + 384) - 24) + 8, (_yv + 216) - 24 - (n * 8), string(iGun));
        n++;
    }
    
    if (iFoot > 0)
    {
        draw_sprite(s15_ShopHUD, 2, (_xv + 384) - 24, (_yv + 216) - 24 - (n * 8));
        draw_text(((_xv + 384) - 24) + 8, (_yv + 216) - 24 - (n * 8), string(iFoot));
        n++;
    }
    
    if (iMagnet > 0)
    {
        draw_sprite(s15_ShopHUD, 3, (_xv + 384) - 24, (_yv + 216) - 24 - (n * 8));
        n++;
    }
    
    if (iLightning > 0)
    {
        draw_sprite(s15_ShopHUD, 4, (_xv + 384) - 24, (_yv + 216) - 24 - (n * 8));
        n++;
    }
    
    if (iJump > 0)
    {
        draw_sprite(s15_ShopHUD, 5, (_xv + 384) - 24, (_yv + 216) - 24 - (n * 8));
        n++;
    }
}

if (state == 4)
{
    var _xText = _xv + 16;
    var _yText = _yv + 16;
    
    if (metaTrigger >= 3 && soldOutCount > 0)
    {
        scrSetFont(global.fontTall);
        draw_text(_xText, _yText, scrStringManual("game_meta_message_15", 0));
        scrSetFont(global.fontDefault);
    }
    else if (soldOutCount > 0)
    {
        scrSetFont(global.fontTall);
        draw_text(_xText, _yText, scrStringLimit("bought_last_one", 44));
        scrSetFont(global.fontDefault);
    }
    else if (notEnoughCount > 0)
    {
        scrSetFont(global.fontTall);
        draw_text(_xText, _yText, scrStringLimit("not_enough_coins", 44));
        scrSetFont(global.fontDefault);
    }
    else if (substate == 0)
    {
        scrSetFont(global.fontTall);
        draw_text(_xText, _yText, scrStringLimit("welcome_to_my_shop", 44));
        scrSetFont(global.fontDefault);
        draw_sprite(sArrowMore, 0, _xv + 340, _yv + 36);
    }
    else if (substate == 1)
    {
        scrSetFont(global.fontTall);
        
        if (sel != 10)
        {
            if (shopBought[sel + ((level - 1) * 3)] == 1)
            {
                draw_text(_xText, _yText, scrStringLimit("item_thanks_desc", 44));
            }
            else if (shopItems[sel + ((level - 1) * 3)] < 2)
            {
                if (iRecov > 0)
                    draw_text(_xText, _yText, scrStringLimit("item_recovery2_desc", 44));
                else
                    draw_text(_xText, _yText, scrStringLimit("item_recovery_desc", 44));
            }
            else if (shopItems[sel + ((level - 1) * 3)] < 4)
            {
                if (iGun > 0)
                    draw_text(_xText, _yText, scrStringLimit("item_power2_desc", 44));
                else
                    draw_text(_xText, _yText, scrStringLimit("item_power_desc", 44));
            }
            else if (shopItems[sel + ((level - 1) * 3)] < 6)
            {
                if (iFoot > 0)
                    draw_text(_xText, _yText, scrStringLimit("item_lightfoot2_desc", 44));
                else
                    draw_text(_xText, _yText, scrStringLimit("item_lightfoot_desc", 44));
            }
            else if (shopItems[sel + ((level - 1) * 3)] == 6)
            {
                draw_text(_xText, _yText, scrStringLimit("item_magnet_desc", 44));
            }
            else if (shopItems[sel + ((level - 1) * 3)] == 7)
            {
                draw_text(_xText, _yText, scrStringLimit("item_lightning_desc", 44));
            }
            else if (shopItems[sel + ((level - 1) * 3)] == 8)
            {
                draw_text(_xText, _yText, scrStringLimit("item_doublejump_desc", 44));
            }
        }
        
        scrStringDraw(_xv + 32, _yv + 128, "exit");
        draw_sprite(s15_Coin, 0, _xv + 32, _yv + 176);
        draw_text(_xv + 48, _yv + 176, string(coins));
        scrSetFont(global.fontDefault);
        
        for (var i = 0; i < 3; i++)
        {
            if (shopBought[i + ((level - 1) * 3)] == 1)
            {
                draw_text(_xv + 32 + (i * 64), _yv + 80 + 24, scrStringLimit("sold", 4));
            }
            else
            {
                draw_sprite(s15_ShopItems, shopItems[i + ((level - 1) * 3)], _xv + 32 + (i * 64), _yv + 80);
                draw_text(_xv + 32 + (i * 64) + 16, _yv + 80 + 24, string(shopPrices[i + ((level - 1) * 3)]));
            }
        }
        
        if (sel < 10)
            draw_sprite(s15_MenuHand, 9, _xv + 16 + (64 * sel), _yv + 80 + 1);
        else
            draw_sprite(s15_MenuHand, 9, _xv + 16, _yv + 80 + 48 + 1);
    }
    else if (substate == 2)
    {
        scrSetFont(global.fontTall);
        draw_text(_xText, _yText, scrStringLimit("good_luck", 42));
        scrSetFont(global.fontDefault);
        draw_sprite(sArrowMore, 0, _xv + 340, _yv + 36);
    }
}
else if (state == -99)
{
    scrSetFont(global.fontTall);
    draw_text_centered(_xv + 192, _yv + 96, scrStringExt("game_over", "*", 42, 4), 8);
    scrSetFont(global.fontDefault);
    
    if (newHighFloor && !global.attractMode && global.cheatID != 1)
    {
        textTimer++;
        
        if ((floor(textTimer / 16) % 2) == 0)
            draw_text_bg_centered(_xv + 192, _yv + 128, scrStringExt("new_floor", "*", 42, 4), 0, 8, 8, 1);
    }
}
