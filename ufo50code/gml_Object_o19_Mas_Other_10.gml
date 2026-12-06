if (currMenu == 0)
{
    scrGetInput(0);
    var menuSelPrev = menuSel;
    menuSel = scr19_MenuInput(pressUp, pressDown, menuSel, 0, 2, false);
    
    if (menuSel != menuSelPrev)
        scrSfx(soundMainMenuNavi, 10);
    
    if (fire2pressed)
    {
        t = 0;
        subMenu = 0;
        pageInit = false;
        pageLen = -1;
        
        if (menuSel == 0)
        {
            scrSfx(soundMainMenuSelect, 20);
            menuSel = 0;
            storeText = 0;
            storeTextCount = 0;
            storeCashBuffer = global.g19_cash;
            storeCashBufferChunk = -1;
            nextMenu = 1;
            currMenu = 9;
        }
        else if (menuSel == 1)
        {
            scrSfx(soundMainMenuSelect, 20);
            menuSel = 0;
            menuSel2 = 0;
            menuSel3 = 0;
            itemFocus = 0;
            listOffset = 0;
            var loadItemCount = 0;
            var itemTotal = ds_grid_width(global.g19_dsItem);
            
            for (var i = 0; i < itemTotal; i++)
            {
                if (global.g19_invStock[i] > 0)
                {
                    itemListLoad[loadItemCount] = i;
                    loadItemCount++;
                }
            }
            
            if (loadItemCount == 0)
            {
                menuSel = 99;
                pageInit = true;
            }
            
            nextMenu = 2;
            currMenu = 9;
        }
        else if (menuSel == 2)
        {
            scrSfx(soundDive, 20);
            scrSaveGame(0);
            nextMenu = 20;
            currMenu = 9;
        }
    }
}
else if (currMenu == 1)
{
    scrGetInput(0);
    var returnToMain = false;
    
    if (storeCashBufferChunk != -1)
    {
        storeCashBuffer -= storeCashBufferChunk;
        
        if (storeCashBuffer <= global.g19_cash)
        {
            mute(soundItemBuy);
            storeCashBuffer = global.g19_cash;
            storeCashBufferChunk = -1;
        }
    }
    
    if (storeTextCount < 20)
        storeTextCount++;
    
    if (!pageInit)
    {
        var itemsOnPage = array_length(itemListShop[subMenu]) - 1;
        pageLen++;
        cantSet[pageLen] = 0;
        var itemCurrPrice = ds_grid_get(global.g19_dsItem, itemListShop[subMenu][pageLen], 7);
        var relicBlock = false;
        
        for (var i = 0; i < 2; i++)
        {
            var relicCurr = ds_grid_get(global.g19_dsItem, itemListShop[subMenu][pageLen], 8 + (i * 2));
            
            if (relicCurr != -1)
            {
                var relicNeed = ds_grid_get(global.g19_dsItem, itemListShop[subMenu][pageLen], 9 + (i * 2));
                
                if (global.g19_relicStock[relicCurr] < relicNeed)
                    relicBlock = true;
            }
        }
        
        currItemStock = global.g19_invStock[itemListShop[subMenu][pageLen]];
        currItemMax = ds_grid_get(global.g19_dsItem, itemListShop[subMenu][pageLen], 6);
        
        if (global.g19_cash < itemCurrPrice || relicBlock)
            cantSet[pageLen] = 1;
        else if (currItemStock >= currItemMax)
            cantSet[pageLen] = 2;
        
        if (pageLen == itemsOnPage)
            pageInit = true;
    }
    
    var menuSelPrev = menuSel;
    
    if (pressUp)
    {
        menuSel--;
        
        if (menuSel < 0)
            menuSel = 99;
        else if (menuSel == 98)
            menuSel = pageLen;
    }
    else if (pressDown)
    {
        menuSel++;
        
        if (menuSel < 99)
        {
            if (menuSel > pageLen)
                menuSel = 99;
        }
        else
        {
            menuSel = 0;
        }
    }
    
    if (menuSel != menuSelPrev)
        scrSfx(soundListNavi, 10);
    
    var subMenuPrev = subMenu;
    subMenu = scr19_MenuInput(pressLeft, pressRight, subMenu, 0, 4, true);
    
    if (subMenu != subMenuPrev)
    {
        scrSfx(soundTabNavi, 15);
        pageInit = false;
        pageLen = -1;
        menuSel = 0;
    }
    
    if (fire2pressed)
    {
        if (menuSel == 99)
        {
            returnToMain = true;
        }
        else if (pageInit)
        {
            if (cantSet[menuSel] == 0)
            {
                scrSfx(soundItemBuy, 20, true);
                storeText = 2;
                storeTextCount = 0;
                var itemPrice = ds_grid_get(global.g19_dsItem, itemListShop[subMenu][menuSel], 7);
                storeCashBufferChunk = ceil(itemPrice / 30);
                global.g19_cash -= itemPrice;
                
                for (var i = 0; i < 2; i++)
                {
                    var relicCurr = ds_grid_get(global.g19_dsItem, itemListShop[subMenu][menuSel], 8 + (i * 2));
                    
                    if (relicCurr != -1)
                    {
                        var relicNeed = ds_grid_get(global.g19_dsItem, itemListShop[subMenu][menuSel], 9 + (i * 2));
                        global.g19_relicStock[relicCurr] -= relicNeed;
                    }
                }
                
                global.g19_invStock[itemListShop[subMenu][menuSel]]++;
                pageInit = false;
                pageLen = -1;
            }
            else
            {
                scrSfx(soundNope, 11);
                
                if (cantSet[menuSel] == 1)
                    storeText = 4;
                else
                    storeText = 6;
                
                storeTextCount = 0;
            }
        }
    }
    else if (fire1pressed)
    {
        returnToMain = true;
    }
    
    if (returnToMain)
    {
        muteBGM();
        scrSfx(soundMainMenuReturn, 20);
        t = 0;
        menuSel = 0;
        nextMenu = 0;
        currMenu = 9;
    }
}
else if (currMenu == 2)
{
    scrGetInput(0);
    var returnToMain = false;
    
    if (!pageInit)
    {
        var itemsOnPage = array_length(itemListLoad) - 1;
        pageLen++;
        cantSet[pageLen] = 0;
        var iCheck = itemListLoad[pageLen];
        
        if ((global.g19_invStock[iCheck] - itemEquipCount[iCheck]) == 0)
            cantSet[pageLen] = 1;
        
        if (pageLen == itemsOnPage)
            pageInit = true;
    }
    
    if (subMenu == 0)
    {
        if (pageLen != -1)
        {
            var menuSelPrev = menuSel;
            
            if (pressUp)
            {
                menuSel--;
                
                if (menuSel > 3 && (menuSel + listOffset) < 4)
                    listOffset++;
                
                if (menuSel < 0)
                {
                    menuSel = 99;
                    
                    while ((pageLen + listOffset) > 9)
                        listOffset--;
                }
                else if (menuSel == 98)
                {
                    menuSel = max(pageLen, 0);
                }
            }
            else if (pressDown)
            {
                menuSel++;
                
                if ((pageLen - menuSel) > 3 && (menuSel + listOffset) > 5)
                    listOffset--;
                
                if (menuSel < 99)
                {
                    if (menuSel > pageLen)
                        menuSel = 99;
                }
                else
                {
                    menuSel = 0;
                    listOffset = 0;
                }
            }
            
            if (menuSel != menuSelPrev)
                scrSfx(soundListNavi, 10);
        }
        
        if (pressRight)
        {
            scrSfx(soundListNavi, 10);
            subMenu = 1;
        }
        else if (fire2pressed)
        {
            if (menuSel == 99)
            {
                returnToMain = true;
            }
            else if (pageInit)
            {
                if (cantSet[menuSel] == 0)
                {
                    scrSfx(soundItemSet, 15);
                    t = 0;
                    subMenu = 1;
                    itemFocus = 1;
                    menuSel2 = 0;
                }
                else
                {
                    scrSfx(soundNope, 11);
                }
            }
        }
        else if (fire1pressed)
        {
            returnToMain = true;
        }
    }
    else if (subMenu == 1)
    {
        if (t++ >= 8)
            t = 0;
        
        if (itemFocus < 2)
        {
            var menuSelPrev = menuSel2;
            menuSel2 = scr19_MenuInput(pressUp, pressDown, menuSel2, 0, 5, true);
            
            if (itemFocus == 0)
            {
                if (menuSel2 != menuSelPrev)
                    scrSfx(soundListNavi, 10);
            }
            else if (menuSel2 != menuSelPrev)
            {
                scrSfx(soundTargetNavi, 10);
            }
        }
        else
        {
            var menuSelPrev = menuSel3;
            menuSel3 = scr19_MenuInput(pressUp, pressDown, menuSel3, 0, 5, true);
            
            if (menuSel3 != menuSelPrev)
                scrSfx(soundTargetNavi, 10);
        }
        
        if (pressLeft)
        {
            if (itemFocus == 0)
            {
                scrSfx(soundListNavi, 10);
                subMenu = 0;
            }
        }
        else if (fire2pressed)
        {
            if (itemFocus == 0)
            {
                scrSfx(soundItemSet, 15);
                t = 0;
                menuSel3 = menuSel2;
                itemFocus = 2;
            }
            else if (itemFocus == 1)
            {
                scrSfx(soundItemEquip, 20);
                itemFocus = 0;
                var prevItem = global.g19_invEquip[menuSel2];
                
                if (prevItem != -1)
                    itemEquipCount[prevItem]--;
                
                var itemLoadHold = itemListLoad[menuSel];
                itemEquipCount[itemLoadHold]++;
                global.g19_invEquip[menuSel2] = itemLoadHold;
                pageInit = false;
                pageLen = -1;
                subMenu = 0;
            }
            else if (itemFocus == 2)
            {
                itemFocus = 0;
                
                if (menuSel2 != menuSel3)
                {
                    scrSfx(soundItemSwap, 20);
                    var itemBuffer = global.g19_invEquip[menuSel2];
                    global.g19_invEquip[menuSel2] = global.g19_invEquip[menuSel3];
                    global.g19_invEquip[menuSel3] = itemBuffer;
                    menuSel2 = menuSel3;
                }
                else
                {
                    scrSfx(soundItemUnequip, 20);
                    var prevItem = global.g19_invEquip[menuSel3];
                    
                    if (prevItem != -1)
                    {
                        itemEquipCount[prevItem]--;
                        global.g19_invEquip[menuSel3] = -1;
                        pageInit = false;
                        pageLen = -1;
                    }
                }
            }
        }
        else if (fire1pressed)
        {
            if (itemFocus == 0)
            {
                returnToMain = true;
            }
            else if (itemFocus == 1)
            {
                t = 0;
                itemFocus = 0;
                subMenu = 0;
            }
            else if (itemFocus == 2)
            {
                itemFocus = 0;
            }
        }
    }
    
    if (returnToMain)
    {
        muteBGM();
        scrSfx(soundMainMenuReturn, 20);
        t = 0;
        menuSel = 1;
        nextMenu = 0;
        currMenu = 9;
    }
}
else if (currMenu == 5)
{
    scrGetInput(0);
    
    if (fire2pressed)
    {
        var currPearlItem = global.g19_pearlContent[global.g19_pearlCount];
        global.g19_invStock[currPearlItem] = min(global.g19_invStock[currPearlItem] + 1, ds_grid_get(global.g19_dsItem, currPearlItem, 6));
        global.g19_pearlCount--;
        
        if (global.g19_pearlCount > 0)
        {
            currPearlItem = global.g19_pearlContent[global.g19_pearlCount];
            var pearlItemName = ds_grid_get(global.g19_dsItem, currPearlItem, 0);
            pearlItemType = ds_grid_get(global.g19_dsItem, currPearlItem, 1);
            pearlItemElm = ds_grid_get(global.g19_dsItem, currPearlItem, 2);
            textBoxLines = 1;
            textBox[0] = scrStringVal("inside_pearl", "%% " + pearlItemName);
        }
        else
        {
            t = 0;
            iRest = 0;
            currMenu = 6;
        }
    }
}
else if (currMenu == 6)
{
    if (t == 0)
        scrBGM(bgm19_stingRest, false);
    
    t++;
    
    if (t == 20)
    {
        iRest = 1;
    }
    else if (t == 40)
    {
        iRest = 0;
    }
    else if (t == 60)
    {
        iRest = 1;
    }
    else if (t == 80)
    {
        iRest = 0;
    }
    else if (t == 150)
    {
        iRest = 2;
    }
    else if (t == 180)
    {
        iRest = 3;
    }
    else if (t == 210)
    {
        iRest = 2;
    }
    else if (t == 240)
    {
        iRest = 3;
    }
    else if (t >= 330)
    {
        t = 0;
        scrSaveGame(0);
        currMenu = 9;
        nextMenu = 0;
    }
}
else if (currMenu == 9)
{
    if (nextMenu < 20)
    {
        if (t++ >= 10)
        {
            if (nextMenu == 1)
                scrBGM(bgm19_shop);
            else if (nextMenu == 2)
                scrBGM(bgm19_loadout);
            
            t = 0;
            currMenu = nextMenu;
        }
    }
    else if (t++ >= 45)
    {
        global.g19_xspawn = 1064;
        global.g19_yspawn = 40;
        global.g19_spawndir = 3;
        global.g19_misty = 0;
        scr19_PlayerLevel();
        
        for (var i = 0; i < 3; i++)
        {
            global.g19_alive[i] = true;
            global.g19_life[i] = lifeMax[i];
        }
        
        for (var i = 0; i < 6; i++)
        {
            if (global.g19_invEquip[i] == -1)
                global.g19_invUses[i] = 0;
            else
                global.g19_invUses[i] = ds_grid_get(global.g19_dsItem, global.g19_invEquip[i], 4);
        }
        
        room_restart();
        exit;
    }
}
