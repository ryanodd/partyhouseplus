if (state == 0)
{
    var xv = camera_get_view_x(view_get_camera(0));
    var yv = camera_get_view_y(view_get_camera(0));
    draw_clear(cb);
    
    if (currMenu == 0)
    {
        var xMenu = xv + 256;
        var yMenu = yv + 40;
        scrDrawMenuBorder(xMenu, yMenu, 104, 80);
        var stringLevel = string_format(global.g19_level, 2, 0);
        stringLevel = string_replace_all(stringLevel, " ", "0");
        draw_text(xMenu + 8, yMenu + 8, scrString("level_abbreviated") + string(stringLevel));
        var levelPart = floor((global.g19_experience / expNeed[global.g19_level]) * 10);
        
        for (var i = 0; i < 10; i++)
        {
            var lImg = 0;
            
            if (i < levelPart)
                lImg = 1;
            
            draw_sprite(s19_HudExp, lImg, xMenu + 56 + (4 * i), yMenu + 8);
        }
        
        var stringBank = string_format(global.g19_cash, 4, 0);
        stringBank = string_replace_all(stringBank, " ", "0");
        scrStringDraw(xMenu + 8, yMenu + 24, "bank");
        draw_sprite(s19_MenuCoin, 0, xMenu + 56, yMenu + 24);
        draw_text(xMenu + 64, yMenu + 24, stringBank);
        var stringDepth = string_format(global.g19_maxDepth, 4, 0);
        stringDepth = string_replace_all(stringDepth, " ", "0");
        scrStringDraw(xMenu + 8, yMenu + 40, "depth");
        draw_text(xMenu + 64, yMenu + 40, stringDepth);
        
        for (var i = 0; i < 8; i++)
        {
            var xRelic, yRelic;
            
            if (i < 4)
            {
                xRelic = xMenu + 8 + (24 * i);
                yRelic = yMenu + 56;
            }
            else
            {
                xRelic = xMenu + 8 + (24 * (i - 4));
                yRelic = yMenu + 64;
            }
            
            draw_sprite(s19_MenuRelic, i, xRelic, yRelic);
            draw_text(xRelic + 8, yRelic, global.g19_relicStock[i]);
        }
        
        draw_sprite(s19_MenuMain, 0, xv + 176, yv + 40);
        draw_sprite(s19_MenuMain, 1, xv + 176, yv + 96);
        draw_sprite(s19_MenuMain, 2, xv + 176, yv + 152);
        
        if (menuSel == 0)
            draw_sprite(s19_MenuCursor2, 1, xv + 152, yv + 48);
        else if (menuSel == 1)
            draw_sprite_ext(s19_MenuCursor2, 1, xv + 224, yv + 104, -1, 1, 0, c_white, 1);
        else
            draw_sprite(s19_MenuCursor2, 1, xv + 152, yv + 160);
    }
    else if (currMenu == 1)
    {
        var xMenu = xv + 64;
        var yMenu = yv + 48;
        scrDrawMenuBorder(xMenu, yMenu, 256, 120);
        scrDrawMenuBorder(xMenu, yMenu + 112, 200, 32);
        scrDrawMenuBorder(xMenu + 200, yMenu + 112, 56, 32);
        scrDrawMenuBorder(xMenu + 224, yMenu - 32, 64, 64);
        draw_rectangle_color(xMenu + 32, yMenu - 8, (xMenu + 112) - 1, (yMenu + 8) - 1, cb, cb, cb, cb, 0);
        draw_sprite(s19_Shopkeeper, 0, xMenu + 232, yMenu - 24);
        var _equipSame = true;
        var _equipSameItem = global.g19_invEquip[0];
        
        if (_equipSameItem == -1)
        {
            _equipSame = false;
        }
        else
        {
            for (var i = 0; i < 3; i++)
            {
                for (var j = 0; j < 2; j++)
                {
                    var ii = (i * 2) + j;
                    
                    if (global.g19_invEquip[ii] != _equipSameItem)
                    {
                        _equipSame = false;
                        break;
                    }
                }
            }
        }
        
        if (_equipSame)
            storeText = 8;
        
        for (var i = 0; i < storeTextCount; i++)
        {
            var ii = floor(i / 10);
            var xstr = (xMenu + 128 + (i * 8)) - (ii * 80);
            var ystr = (yMenu - 16) + (ii * 8);
            draw_text(xstr, ystr, string_char_at(strStore[storeText + ii], (i % 10) + 1));
        }
        
        for (var i = 0; i < 5; i++)
        {
            var textInsert = 0;
            
            if (i == subMenu)
            {
                textInsert = -8;
                draw_sprite(s19_MenuCursor, 3, xMenu + 24 + (16 * i), yMenu - 16);
                draw_sprite(s19_MenuCursor, 2, xMenu + 48 + (16 * i), yMenu - 16);
            }
            
            draw_sprite(s19_MenuItemTab, i, xMenu + 32 + (16 * i), (yMenu - 8) + textInsert);
        }
        
        if (menuSel != 99)
            draw_sprite(s19_MenuCursor, 0, xMenu + 16, yMenu + 16 + (8 * menuSel));
        else
            draw_sprite(s19_MenuCursor, 0, xMenu + 16, yMenu + 96);
        
        for (var i = 0; i < (pageLen + 1); i++)
        {
            var textInsert = 0;
            
            if (i == menuSel)
                textInsert = -8;
            
            var currItemName = ds_grid_get(global.g19_dsItem, itemListShop[subMenu][i], 0);
            var currItemHold = global.g19_invStock[itemListShop[subMenu][i]];
            var currItemMax = ds_grid_get(global.g19_dsItem, itemListShop[subMenu][i], 6);
            var currItemPrice = ds_grid_get(global.g19_dsItem, itemListShop[subMenu][i], 7);
            var currItemElement = ds_grid_get(global.g19_dsItem, itemListShop[subMenu][i], 2);
            
            if (currItemElement == -1)
                currItemElement = 3;
            
            var ci = 16777215;
            
            if (cantSet[i] != 0)
                ci = global.palette[22];
            
            var purp = min(cantSet[i], 1);
            draw_sprite(s19_MenuItemType, subMenu + (purp * 10), xMenu + 32 + textInsert, yMenu + 16 + (8 * i));
            draw_sprite(s19_MenuItemElement, currItemElement + (purp * 8), xMenu + 40 + textInsert, yMenu + 16 + (8 * i));
            draw_text_color(xMenu + 56 + textInsert, yMenu + 16 + (8 * i), currItemName, ci, ci, ci, ci, 1);
            draw_text_color(xMenu + 144, yMenu + 16 + (8 * i), string(currItemHold) + "/" + string(currItemMax), ci, ci, ci, ci, 1);
            draw_sprite(s19_MenuCoin, purp, xMenu + 176, yMenu + 16 + (8 * i));
            draw_text_color(xMenu + 184, yMenu + 16 + (8 * i), currItemPrice, ci, ci, ci, ci, 1);
        }
        
        if (menuSel != 99)
            scrStringDraw(xMenu + 32, yMenu + 96, "return");
        else
            scrStringDraw(xMenu + 24, yMenu + 96, "return");
        
        scrStringDraw(xMenu + 16, yMenu + 120, "relic_cost");
        
        if (menuSel != 99)
        {
            var relic;
            
            for (var i = 8; i <= 11; i++)
                relic[i - 8] = ds_grid_get(global.g19_dsItem, itemListShop[subMenu][menuSel], i);
            
            for (var i = 0; i < 4; i += 2)
            {
                if (relic[i] != -1)
                {
                    draw_sprite(s19_MenuRelic, relic[i], xMenu + 136, yMenu + 120 + (4 * i));
                    draw_text(xMenu + 144, yMenu + 120 + (4 * i), string(relic[1 + i]) + " (" + string(global.g19_relicStock[relic[i]]) + ")");
                }
            }
        }
        
        var stringBank = string_format(storeCashBuffer, 4, 0);
        stringBank = string_replace_all(stringBank, " ", "0");
        scrStringDraw(xMenu + 208, yMenu + 120, "bank");
        draw_text(xMenu + 216, yMenu + 128, stringBank);
        draw_sprite(s19_MenuCoin, 0, xMenu + 208, yMenu + 128);
    }
    else if (currMenu == 2)
    {
        var xMenu = xv + 32;
        var yMenu = yv + 48;
        var selOff = menuSel + listOffset;
        scrDrawMenuBorder(xMenu, yMenu, 144, 128);
        scrDrawMenuBorder(xMenu, yMenu + 120, 80, 24);
        scrDrawMenuBorder(xMenu + 80, yMenu + 120, 64, 24);
        draw_sprite(s19_MenuBox, 0, xMenu + 16, yMenu - 24);
        
        if (menuSel != 99)
        {
            if (subMenu == 0 || (subMenu == 1 && itemFocus == 1 && t < 6))
                draw_sprite(s19_MenuCursor, 0, xMenu, yMenu + 16 + (8 * selOff));
            else if (itemFocus == 1)
                draw_sprite(s19_MenuCursor, 6, xMenu, yMenu + 16 + (8 * selOff));
        }
        else if (subMenu == 0)
        {
            draw_sprite(s19_MenuCursor, 0, xMenu, yMenu + 104);
        }
        
        var lLength = min(pageLen + 1, 10);
        
        for (var i = 0; i < lLength; i++)
        {
            var textInsert = 0;
            
            if ((subMenu == 0 || itemFocus == 1) && i == selOff)
                textInsert = -8;
            
            var ii = i - listOffset;
            var ci = 16777215;
            
            if (cantSet[ii] == 1)
                ci = global.palette[22];
            
            var currItemType = ds_grid_get(global.g19_dsItem, itemListLoad[ii], 1);
            var currItemName = ds_grid_get(global.g19_dsItem, itemListLoad[ii], 0);
            var currItemHold = global.g19_invStock[itemListLoad[ii]];
            var currItemAvailable = currItemHold - itemEquipCount[itemListLoad[ii]];
            var currItemMax = ds_grid_get(global.g19_dsItem, itemListLoad[ii], 6);
            var currItemElement = ds_grid_get(global.g19_dsItem, itemListLoad[ii], 2);
            
            if (currItemElement == -1)
                currItemElement = 3;
            
            draw_sprite(s19_MenuItemType, currItemType + (cantSet[ii] * 10), xMenu + 16 + textInsert, yMenu + 16 + (8 * i));
            draw_sprite(s19_MenuItemElement, currItemElement + (cantSet[ii] * 8), xMenu + 24 + textInsert, yMenu + 16 + (8 * i));
            draw_text_color(xMenu + 40 + textInsert, yMenu + 16 + (8 * i), currItemName, ci, ci, ci, ci, 1);
            draw_text_color(xMenu + 120, yMenu + 16 + (8 * i), currItemAvailable, ci, ci, ci, ci, 1);
        }
        
        if (listOffset < 0)
            draw_sprite(s19_MenuCursor, 4, xMenu + 72, yMenu + 8);
        
        if (pageLen > (9 - listOffset))
            draw_sprite(s19_MenuCursor, 5, xMenu + 72, yMenu + 96);
        
        if (subMenu > 0 || menuSel != 99)
            scrStringDraw(xMenu + 16, yMenu + 104, "return");
        else
            scrStringDraw(xMenu + 8, yMenu + 104, "return");
        
        scrStringDraw(xMenu + 8, yMenu + 128, "power_abbreviated");
        scrStringDraw(xMenu + 88, yMenu + 128, "number_of_uses_abbreviated");
        
        if ((subMenu == 0 || (subMenu == 1 && itemFocus == 1)) && menuSel != 99)
        {
            var currItemPow = ds_grid_get(global.g19_dsItem, itemListLoad[menuSel], 3);
            var currItemUse = ds_grid_get(global.g19_dsItem, itemListLoad[menuSel], 4);
            
            if (currItemPow == -1)
            {
                currItemPow = "----";
            }
            else
            {
                currItemPow = string_format(currItemPow * 10, 4, 0);
                currItemPow = string_replace_all(currItemPow, " ", "0");
            }
            
            if (currItemUse == -1)
            {
                currItemUse = "--";
            }
            else
            {
                currItemUse = string_format(currItemUse, 2, 0);
                currItemUse = string_replace_all(currItemUse, " ", "0");
            }
            
            draw_text(xMenu + 40, yMenu + 128, currItemPow);
            draw_text(xMenu + 120, yMenu + 128, currItemUse);
        }
        
        xMenu = xv + 216;
        yMenu = yv + 64;
        draw_text(xMenu + 48, yMenu - 24, global.g19_lizName[0]);
        draw_text(xMenu + 48, yMenu + 32, global.g19_lizName[1]);
        draw_text(xMenu + 48, yMenu + 88, global.g19_lizName[2]);
        draw_sprite(s19_LizardPortrait, 0, xMenu + 88, yMenu - 32);
        draw_sprite(s19_LizardPortrait, 1, xMenu + 88, yMenu + 24);
        draw_sprite(s19_LizardPortrait, 2, xMenu + 88, yMenu + 80);
        
        if (subMenu == 1)
        {
            if (itemFocus == 2)
            {
                cursorY = yMenu + (8 * menuSel3);
                
                if (menuSel3 > 3)
                    cursorY += 80;
                else if (menuSel3 > 1)
                    cursorY += 40;
                
                draw_sprite(s19_MenuCursor, 0, xMenu - 16, cursorY);
            }
            
            var cursImg = 0;
            
            if (!(itemFocus < 2 || t < 6))
                cursImg = 6;
            
            var cursorY = yMenu + (8 * menuSel2);
            
            if (menuSel2 > 3)
                cursorY += 80;
            else if (menuSel2 > 1)
                cursorY += 40;
            
            draw_sprite(s19_MenuCursor, cursImg, xMenu - 16, cursorY);
        }
        
        for (var i = 0; i < 6; i++)
        {
            var yOff = 8 * i;
            
            if (i > 3)
                yOff += 80;
            else if (i > 1)
                yOff += 40;
            
            var textInsert = 0;
            
            if (subMenu == 1)
            {
                if (i == menuSel2 || (itemFocus == 2 && i == menuSel3))
                    textInsert = -8;
            }
            
            if (global.g19_invEquip[i] != -1)
            {
                var currItemType = ds_grid_get(global.g19_dsItem, global.g19_invEquip[i], 1);
                var currItemElement = ds_grid_get(global.g19_dsItem, global.g19_invEquip[i], 2);
                
                if (currItemElement == -1)
                    currItemElement = 3;
                
                draw_sprite(s19_MenuItemType, currItemType, xMenu + textInsert, yMenu + yOff);
                draw_sprite(s19_MenuItemElement, currItemElement, xMenu + 8 + textInsert, yMenu + yOff);
                draw_text(xMenu + 24 + textInsert, yMenu + yOff, ds_grid_get(global.g19_dsItem, global.g19_invEquip[i], 0));
            }
            else if ((i % 2) == 0)
            {
                scrStringDraw(xMenu + textInsert, yMenu + yOff, "left_abbreviated");
                draw_text(xMenu + textInsert + 24, yMenu + yOff, "--------");
            }
            else
            {
                scrStringDraw(xMenu + textInsert, yMenu + yOff, "right_abbreviated");
                draw_text(xMenu + textInsert + 24, yMenu + yOff, "--------");
            }
        }
    }
    else if (currMenu == 5)
    {
        var yMenu = yv + 160;
        var currItemElement = pearlItemElm;
        
        if (currItemElement == -1)
            currItemElement = 3;
        
        draw_text(xv + 16, yMenu + 8, textBox[0]);
        var iconPos = xv + 16 + (8 * (string_pos("%", textBox[0]) - 1));
        draw_sprite(s19_MenuItemType, pearlItemType, iconPos, yMenu + 8);
        draw_sprite(s19_MenuItemElement, currItemElement, iconPos + 8, yMenu + 8);
    }
    else if (currMenu == 6)
    {
        draw_sprite(s19_LizardRest, iRest, (xv + 192) - 24, yv + 80);
    }
}

if (state == 1)
{
    var xv = camera_get_view_x(view_get_camera(0));
    var yv = camera_get_view_y(view_get_camera(0));
    
    if (stateTrans == 1)
    {
        var st = stepTrans * 16;
        
        if (dirTrans == 0)
        {
            var dbor = (ceil(((xv + 64 + 96) - 1) + st) / 16) * 16;
            draw_rectangle_color(xv + 64, yv, dbor, yv + 224, cb, cb, cb, cb, 0);
        }
        else if (dirTrans == 1)
        {
            var dbor = (ceil((yv + 224) - st) / 16) * 16;
            draw_rectangle_color(xv + 64, dbor, xv + 384, yv + 224, cb, cb, cb, cb, 0);
        }
        else if (dirTrans == 2)
        {
            var dbor = (ceil((xv + 64 + 224) - st) / 16) * 16;
            draw_rectangle_color(dbor, yv, xv + 384, yv + 224, cb, cb, cb, cb, 0);
        }
        else if (dirTrans == 3)
        {
            var dbor = (ceil(yv + st) / 16) * 16;
            draw_rectangle_color(xv + 64, yv, xv + 384, dbor - 9, cb, cb, cb, cb, 0);
        }
    }
    else if (stateTrans == 2)
    {
        var st = stepTrans * 16;
        
        if (dirTrans == 0)
        {
            var dbor = (ceil(xv + 64 + st) / 16) * 16;
            draw_rectangle_color(dbor, yv, xv + 384, yv + 224, cb, cb, cb, cb, 0);
        }
        else if (dirTrans == 1)
        {
            var dbor = (ceil((yv + 224) - st) / 16) * 16;
            draw_rectangle_color(xv + 64, yv, xv + 384, dbor - 9, cb, cb, cb, cb, 0);
        }
        else if (dirTrans == 2)
        {
            var dbor = (ceil((xv + 384) - st) / 16) * 16;
            draw_rectangle_color(xv + 64, yv, dbor - 1, yv + 224, cb, cb, cb, cb, 0);
        }
        else if (dirTrans == 3)
        {
            var dbor = (ceil(yv + st) / 16) * 16;
            draw_rectangle_color(xv + 64, dbor, xv + 384, yv + 224, cb, cb, cb, cb, 0);
        }
    }
    
    scrDrawMenuBorder(xv, yv, 64, 64);
    scrDrawMenuBorder(xv, yv + 48, 64, 128);
    scrDrawMenuBorder(xv, yv + 160, 64, 56);
    var stringLevel = string_format(global.g19_level, 2, 0);
    stringLevel = string_replace_all(stringLevel, " ", "0");
    draw_text(xv + 8, yv + 8, "LV." + stringLevel);
    var levelPart = floor((global.g19_experience / expNeed[global.g19_level]) * 10);
    
    for (var i = 0; i < 10; i++)
    {
        var lImg = 0;
        
        if (i < levelPart)
            lImg = 1;
        
        draw_sprite(s19_HudExp, lImg, xv + 16 + (4 * i), yv + 16);
    }
    
    var stringCash = string_format(global.g19_cash, 4, 0);
    stringCash = string_replace_all(stringCash, " ", "0");
    draw_sprite(s19_MenuCoin, 0, xv + 16, yv + 32);
    draw_text(xv + 24, yv + 32, stringCash);
    
    for (var i = 0; i < 3; i++)
    {
        if (tDamageFeedback[i] < 18)
        {
            var ci = global.palette[0];
            var lImg = 0;
            
            if (!global.g19_alive[i])
            {
                ci = global.palette[9];
                lImg = 4;
            }
            else if (global.g19_life[i] < ((hpMax[lizLevel[i]] / 100) * 30))
            {
                ci = global.palette[2];
                lImg = 2;
            }
            
            draw_text_color(xv + 8, yv + 56 + (32 * i), global.g19_lizName[i], ci, ci, ci, ci, 1);
            var lifePart = ceil((global.g19_life[i] / (lifeMax[i] - 1)) * 9);
            var lifePartPre = ceil((floor(lifePre[i]) / (lifeMax[i] - 1)) * 9);
            
            for (var j = 0; j < 10; j++)
            {
                var lImg2 = 4;
                
                if (j < lifePart)
                    lImg2 = lImg + 1;
                else if (j < lifePartPre)
                    lImg2 = 5;
                
                draw_sprite(s19_HudLife, lImg2, xv + 16 + (4 * j), yv + 64 + (32 * i));
            }
            
            var stringLife = string_format(global.g19_life[i], 4, 0);
            stringLife = string_replace_all(stringLife, " ", "0");
            draw_text_color(xv + 24, yv + 72 + (32 * i), stringLife, ci, ci, ci, ci, 1);
        }
    }
    
    scrStringDraw(xv + 8, yv + 168, "depth");
    var stringDepth = string_format(currDepth, 4, 0);
    stringDepth = string_replace_all(stringDepth, " ", "0");
    draw_text(xv + 24, yv + 176, string(stringDepth));
    draw_text(xv + 16, yv + 184, "/" + string(seaDepth));
    
    if (global.g19_misty > 0)
    {
        draw_sprite(s19_MenuItemType, 4, xv + 8, yv + 200);
        var mistyBar = ceil(global.g19_misty / 500);
        
        for (var i = 0; i < 10; i++)
        {
            if (i >= mistyBar)
                draw_sprite(s19_HudLife, 2, xv + 16 + (4 * i), yv + 200);
            else
                draw_sprite(s19_HudLife, 3, xv + 16 + (4 * i), yv + 200);
        }
    }
    
    if (swimState == 10)
    {
        var xMenu = xv + 64;
        var yMenu = yv + 160;
        scrDrawMenuBorder(xMenu, yMenu, 320, 56);
        
        for (var i = 0; i < textBoxLines; i++)
            draw_text(xMenu + 16, yMenu + 16 + (8 * i), textBox[i]);
        
        if (drawCoin)
        {
            var coinX = xMenu + 16 + (8 * (string_pos("%", textBox[0]) - 1));
            draw_sprite(s19_MenuCoin, 0, coinX, yMenu + 16);
        }
        else if (drawRelic)
        {
            var relicX = xMenu + 16 + (8 * (string_pos("%", textBox[0]) - 1));
            draw_sprite(s19_MenuRelic, relicRewardType, relicX, yMenu + 16);
        }
    }
    
    if (swimState == 20)
    {
        var xMenu = (round(xv / 16) * 16) + 224;
        var yMenu = (round(yv / 16) * 16) + 48;
        scrDrawMenuBorder(xMenu, yMenu, 144, 112);
        scrDrawMenuBorder(xMenu, yMenu + 104, 144, 32);
        draw_sprite(s19_MenuSack, 0, xMenu + 16, yMenu - 8);
        
        for (var i = 0; i < 3; i++)
        {
            if (global.g19_emblem[i])
                draw_sprite(s19_Emblem, i, xMenu + 88 + (16 * i), yMenu + 96);
        }
        
        for (var i = 0; i < (pageLen + 1); i++)
        {
            var xOff = 0;
            
            if (i == menuSel)
                xOff = -8;
            
            var yOff = 8 * i;
            
            if (i > 5)
                yOff += 24;
            else if (i > 3)
                yOff += 16;
            else if (i > 1)
                yOff += 8;
            
            var ci = 16777215;
            
            if (cantSet[i] == 1)
                ci = global.palette[22];
            else if (cantSet[i] == 2)
                ci = global.palette[2];
            
            if (i == menuSel)
            {
                var cursImg = 0;
                
                if (subMenu == 2 && t >= 6)
                    cursImg = 6;
                
                draw_sprite(s19_MenuCursor, cursImg, xMenu, yMenu + 16 + yOff);
            }
            
            if (global.g19_invEquip[i] != -1)
            {
                var currItemType = ds_grid_get(global.g19_dsItem, global.g19_invEquip[i], 1);
                var currItemElement = ds_grid_get(global.g19_dsItem, global.g19_invEquip[i], 2);
                
                if (currItemElement == -1)
                    currItemElement = 3;
                
                draw_sprite(s19_MenuItemType, currItemType + (cantSet[i] * 10), xMenu + 16 + xOff, yMenu + 16 + yOff);
                draw_sprite(s19_MenuItemElement, currItemElement + (cantSet[i] * 8), xMenu + 24 + xOff, yMenu + 16 + yOff);
                draw_text_color(xMenu + 40 + xOff, yMenu + 16 + yOff, ds_grid_get(global.g19_dsItem, global.g19_invEquip[i], 0), ci, ci, ci, ci, 1);
                
                if (global.g19_invUses[i] != -1)
                {
                    var stringUses = string_format(global.g19_invUses[i], 2, 0);
                    stringUses = string_replace(stringUses, " ", "0");
                    draw_text_color(xMenu + 112, yMenu + 16 + yOff, stringUses, ci, ci, ci, ci, 1);
                }
            }
            else if ((i % 2) == 0)
            {
                draw_text(xMenu + 16 + xOff, yMenu + 16 + yOff, "L  --------");
            }
            else
            {
                draw_text(xMenu + 16 + xOff, yMenu + 16 + yOff, "R  --------");
            }
        }
        
        if (pageInit)
        {
            if (menuSel < 6)
            {
                scrStringDraw(xMenu + 16, yMenu + 88, "return");
            }
            else
            {
                draw_sprite(s19_MenuCursor, 0, xMenu, yMenu + 88);
                scrStringDraw(xMenu + 8, yMenu + 88, "return");
            }
        }
        
        for (var i = 0; i < 8; i++)
        {
            var xRelic, yRelic;
            
            if (i < 4)
            {
                xRelic = xMenu + 16 + (24 * i);
                yRelic = yMenu + 112;
            }
            else
            {
                xRelic = xMenu + 16 + (24 * (i - 4));
                yRelic = yMenu + 120;
            }
            
            draw_sprite(s19_MenuRelic, i, xRelic, yRelic);
            draw_text(xRelic + 8, yRelic, global.g19_relicStock[i]);
        }
        
        if (subMenu == 2)
            draw_sprite(s19_MenuCursor, 0, xv, yv + 56 + (32 * menuSel2));
    }
    
    if (stateTrans == 10)
        draw_clear(cb);
}

if (state == 2)
{
    var xv = camera_get_view_x(view_get_camera(0));
    var yv = camera_get_view_y(view_get_camera(0)) + (round(screenShake * 0.12) * scrChoose(-1, 1));
    var yBar = yv + 144;
    draw_clear(cb);
    draw_sprite_part(bg19_DiversBattle, 0, xBattleBG, yBattleBG, 384, 144, xv, yv);
    
    if (battleState == 90 || battleState == 91)
    {
        draw_clear(cb);
        draw_sprite_ext(trnSprt[1], trnImg[1], trnX[1], trnY[1], trnFace[1], trnFaceY[1], trnRot[1], c_white, 1);
        draw_sprite_ext(trnSprt[0], trnImg[0], trnX[0], trnY[0], trnFace[0], 1, 0, c_white, 1);
    }
    
    if (battleState == 91 || battleState == 92)
    {
        draw_rectangle_color(xv, yv, (xv + (16 * tTrans)) - 1, yv + 216, c_white, c_white, c_white, c_white, 0);
        draw_rectangle_color((xv + 384) - (16 * tTrans), yv, xv + 384, yv + 216, c_white, c_white, c_white, c_white, 0);
    }
    
    if (battleState == 100)
        draw_clear(cb);
    
    if (battleState < 90)
    {
        scrDrawMenuBorder(xv, yBar, 384, 72);
        scrDrawMenuBorder(xv + 272, yBar, 112, 72);
        draw_rectangle_color(xv + 16, yBar - 8, (xv + 64) - 1, (yBar + 8) - 1, cb, cb, cb, cb, 0);
        
        for (var i = 0; i < 3; i++)
        {
            var yLiz = yBar - 8;
            
            if (i == lizCurr)
                yLiz -= 8;
            
            if (global.g19_alive[i])
                draw_sprite(s19_MenuLizard, i, xv + 16 + (16 * i), yLiz);
            else
                draw_sprite(s19_MenuLizard, 3, xv + 16 + (16 * i), yLiz);
        }
        
        for (var i = 0; i < 3; i++)
        {
            if (tDamageFeedback[i] < 18)
            {
                var ci = global.palette[0];
                var lImg = 0;
                
                if (!global.g19_alive[i])
                {
                    ci = global.palette[9];
                    lImg = 4;
                }
                else if (global.g19_life[i] < ((hpMax[lizLevel[i]] / 100) * 30))
                {
                    ci = global.palette[2];
                    lImg = 2;
                }
                
                draw_text_color(xv + 280, yBar + 16 + (16 * i), global.g19_lizName[i], ci, ci, ci, ci, 1);
                var lifePart = ceil((global.g19_life[i] / (lifeMax[i] - 1)) * 9);
                var lifePartPre = ceil((floor(lifePre[i]) / (lifeMax[i] - 1)) * 9);
                
                for (var j = 0; j < 10; j++)
                {
                    var lImg2 = 4;
                    
                    if (j < lifePart)
                        lImg2 = lImg + 1;
                    else if (j < lifePartPre)
                        lImg2 = 5;
                    
                    draw_sprite(s19_HudLife, lImg2, xv + 336 + (4 * j), yBar + 16 + (16 * i));
                    
                    if (!drawEnemies)
                        draw_sprite(s19_HudLife, lImg2, xv + 84 + (88 * i) + (4 * j), yBar - 32);
                }
                
                var stringLife = string_format(global.g19_life[i], 4, 0);
                stringLife = string_replace_all(stringLife, " ", "0");
                draw_text_color(xv + 344, yBar + 24 + (16 * i), stringLife, ci, ci, ci, ci, 1);
            }
        }
        
        if (drawEnemies)
        {
            for (var i = 0; i < eCount; i++)
            {
                if (eAlive[i] && eDraw[i])
                {
                    if (eFlick[i] == 0 || eFlick[i] % 3)
                    {
                        var eY = yv + eYOff[i] + eYSine[i];
                        
                        if (eDmgCol[i] != -1 && eFlick[i] > 0)
                        {
                            var ePal = global.palette[11];
                            
                            if (eDmgCol[i] == 1)
                                ePal = global.palette[7];
                            else if (eDmgCol[i] == 2)
                                ePal = global.palette[3];
                            
                            var eShake1 = round(enemyShake * 0.15) * scrChoose(-1, 1);
                            var eShake2 = round(enemyShake * 0.15) * scrChoose(-1, 1);
                            scrSpriteColored(eSprite[i], eImg[i], xv + eX[i] + eShake1, eY + eShake2, 1, 1, ePal);
                        }
                        else
                        {
                            draw_sprite(eSprite[i], eImg[i], xv + eX[i], eY);
                        }
                    }
                }
            }
        }
        else
        {
            for (var i = 0; i < 3; i++)
            {
                var lizImg = 0;
                
                if (!global.g19_alive[i])
                    lizImg = 3;
                
                draw_sprite(s19_LizardPortrait, i + lizImg, xv + 80 + (88 * i), yv + 64);
            }
        }
    }
    
    if (battleState == 0)
    {
        var currItemType, currItemElement;
        
        for (var i = 0; i < 2; i++)
        {
            if (global.g19_invEquip[(lizCurr * 2) + i] != -1)
            {
                txtBattle0[i] = ds_grid_get(global.g19_dsItem, global.g19_invEquip[(lizCurr * 2) + i], 0);
                txtItemUse[i] = string_format(global.g19_invUses[(lizCurr * 2) + i], 2, 0);
                txtItemUse[i] = string_replace_all(txtItemUse[i], " ", "0");
                currItemType[i] = ds_grid_get(global.g19_dsItem, global.g19_invEquip[(lizCurr * 2) + i], 1);
                currItemElement[i] = ds_grid_get(global.g19_dsItem, global.g19_invEquip[(lizCurr * 2) + i], 2);
                
                if (currItemElement[i] == -1)
                    currItemElement[i] = 3;
            }
            else if ((i % 2) == 0)
            {
                txtBattle0[i] = scrStringEven("left_abbreviated", 2) + "--------";
            }
            else
            {
                txtBattle0[i] = scrStringEven("right_abbreviated", 2) + "--------";
            }
        }
        
        for (var i = 0; i < 4; i++)
        {
            var textInsert = 0;
            
            if (menuSel == i)
                textInsert = -8;
            
            var ci = 16777215;
            var unav = 0;
            
            if (i < 2)
            {
                if (global.g19_invEquip[(lizCurr * 2) + i] != -1)
                {
                    if (global.g19_invUses[(lizCurr * 2) + i] != -1)
                    {
                        if (global.g19_invUses[(lizCurr * 2) + i] == 0)
                        {
                            ci = global.palette[22];
                            unav = 1;
                        }
                        else if ((global.g19_invUses[(lizCurr * 2) + i] / ds_grid_get(global.g19_dsItem, global.g19_invEquip[(lizCurr * 2) + i], 4)) <= 0.25)
                        {
                            ci = global.palette[2];
                            unav = 2;
                        }
                        
                        draw_text_color(xv + 128, yBar + 16 + (8 * i), txtItemUse[i], ci, ci, ci, ci, 1);
                    }
                    
                    draw_sprite(s19_MenuItemType, currItemType[i] + (unav * 10), xv + 32 + textInsert, yBar + 16 + (8 * i));
                    draw_sprite(s19_MenuItemElement, currItemElement[i] + (unav * 8), xv + 40 + textInsert, yBar + 16 + (8 * i));
                    draw_text_color(xv + 56 + textInsert, yBar + 16 + (8 * i), txtBattle0[i], ci, ci, ci, ci, 1);
                }
                else
                {
                    draw_text(xv + 32 + textInsert, yBar + 16 + (8 * i), txtBattle0[i]);
                }
            }
            else
            {
                draw_text(xv + 32 + textInsert, yBar + 16 + (8 * i), txtBattle0[i]);
            }
        }
        
        if (subMenu == 0 || t < 6)
            draw_sprite(s19_MenuCursor, 0, xv + 16, yBar + 16 + (8 * menuSel));
        
        if (subMenu > 0)
        {
            for (var i = 0; i < optionCount; i++)
            {
                var textInsert = 0;
                
                if (menuSel2 == i)
                    textInsert = -8;
                
                draw_text(xv + 176 + textInsert, yBar + 16 + (8 * i), battleOptionString[optionMenu1[i]]);
            }
            
            if (subMenu == 1 || t < 6)
                draw_sprite(s19_MenuCursor, 0, xv + 160, yBar + 16 + (8 * menuSel2));
        }
        
        if (subMenu == 1)
        {
            if (optionMenu1[menuSel2] == ACTION_ATTACK)
                draw_sprite(s19_MenuCursor2, 0, xv + eX[menuSel3] + 16, (yv + eYOff[menuSel3]) - 16);
            else if (optionMenu1[menuSel2] == ACTION_DEFEND || optionMenu1[menuSel2] == ACTION_HEAL || optionMenu1[menuSel2] == ACTION_REVIVE)
                draw_sprite(s19_MenuCursor2, 0, xv + 80 + (88 * menuSel3) + 16, (yv + 72) - 24);
        }
    }
    else if (battleState < 90)
    {
        if (textBox[0] == scrString("you_win") || textBox[0] == scrString("level_up"))
        {
            scrSetFont(global.fontTall);
            draw_text(xv + 16, yBar + 16, textBox[0]);
            scrSetFont(global.fontDefault);
        }
        else
        {
            for (var i = 0; i < textBoxLines; i++)
                draw_text(xv + 16, yBar + 16 + (16 * i), textBox[i]);
            
            if (drawCoin)
            {
                var coinX = xv + 16 + (8 * (string_pos("%", textBox[0]) - 1));
                draw_sprite(s19_MenuCoin, 0, coinX, yBar + 16);
            }
            
            if (drawRelic)
            {
                var relicX = xv + 16 + (8 * (string_pos("%", textBox[0]) - 1));
                draw_sprite(s19_MenuRelic, relicRewardType, relicX, yBar + 32);
            }
        }
    }
    
    if (battleState == 9)
    {
        scrSetFont(global.fontTall);
        scrStringDrawCE(xv + 192, yv + 80, "game_over", 4);
        scrSetFont(global.fontDefault);
    }
    else if (battleState == 99)
    {
        draw_clear(cb);
    }
}

if (state == 9)
{
    var xv = camera_get_view_x(view_get_camera(0));
    var yv = camera_get_view_y(view_get_camera(0));
    draw_clear(cb);
    
    if (tEnd >= 0)
        exit;
    
    var imgCuts = iCuts[endingType][stepCuts];
    var yShake = 0;
    
    if (screenShake > 0)
        yShake = round(screenShake * 0.12) * scrChoose(-1, 1);
    
    if (imgCuts >= 0)
    {
        draw_sprite(s19_Cutscene, imgCuts, xv + 96, yv + 40 + yShake);
    }
    else if (imgCuts == -9)
    {
        draw_sprite(s19_CutsceneEnd, 0, (xv + 384) - 96, (yv + 216) - 72);
        
        if (endingType == 1)
        {
            for (var i = 0; i < 4; i++)
            {
                var yf = yv + 24 + (32 * i);
                draw_sprite(s19_ReviveFish, iFish[i], round(xv + xFish[i]), yf);
            }
        }
    }
}
