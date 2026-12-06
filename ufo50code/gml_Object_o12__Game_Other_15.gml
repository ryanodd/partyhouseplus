if (state == GAMESTATE_SHOP)
{
    if (!instance_exists(oTextBox))
    {
        scrGetInput(0);
        
        if (substate == 0)
        {
            scr12_MenuMoveCheck(2, false);
            
            if (fire2pressed)
            {
                if (sel == 0)
                {
                    scrSfx(soundMenuSubEnter, 50);
                    substate = 1;
                }
                else if (sel == 1)
                {
                    scrSfx(soundMenuSubEnter, 50);
                    invPage = 0;
                    substate = 2;
                }
                else if (sel == 2)
                {
                    scrSfx(soundMenuSubExit, 50);
                    state = 0;
                    
                    with (party[0])
                        canCheck = true;
                }
                
                sel = 0;
            }
            else if (fire1pressed)
            {
                scrSfx(soundMenuSubExit, 50);
                sel = 0;
                state = 0;
                
                with (party[0])
                    canCheck = true;
            }
        }
        else if (substate == 1)
        {
            var _selPrev = sel;
            
            if (pressUp)
            {
                if (sel > 0)
                    sel -= 1;
            }
            else if (pressDown)
            {
                if (sel < (shopItemsMax - 1) && shopItems[sel + 1] != "")
                    sel += 1;
            }
            
            if (sel != _selPrev)
                scrSfx(soundMenuNavi, 30);
            
            if (fire2pressed)
            {
                var _invFull = true;
                
                if (teeth >= shopPrices[sel])
                {
                    for (i = 0; i < invMax; i++)
                    {
                        if (inv[i] == "")
                        {
                            inv[i] = shopItems[sel];
                            _invFull = false;
                            break;
                        }
                    }
                    
                    if (_invFull)
                    {
                        scrSfx(soundMenuNope, 50);
                        scrDrawTextBoxOpenedSplit(scrString("shop_inv_full"));
                        
                        with (oTextBox)
                            height = 48;
                        
                        skipFrame = true;
                    }
                    else
                    {
                        scrSfx(soundShopBuy, 60);
                        teeth -= shopPrices[sel];
                        scrDrawTextBoxOpenedSplit(scrStringVal("shop_buy_item", scr12_ItemGetName(shopItems[sel])));
                        
                        with (oTextBox)
                            height = 48;
                        
                        skipFrame = true;
                    }
                }
                else
                {
                    scrSfx(soundMenuNope, 50);
                    scrDrawTextBoxOpenedSplit(scrString("shop_no_teeth"));
                    
                    with (oTextBox)
                        height = 48;
                    
                    skipFrame = true;
                }
            }
            else if (fire1pressed)
            {
                scrSfx(soundMenuSubExit, 50);
                sel = 0;
                substate = 0;
            }
        }
        else if (substate == 2)
        {
            scr12_MenuMoveCheck(10, true);
            
            if (fire2pressed)
            {
                if (sel == 10)
                {
                    scrSfx(soundMenuPage, 50);
                    
                    if (invPage == 0)
                        invPage = 1;
                    else
                        invPage = 0;
                    
                    sel = 0;
                }
                else if (scr12_ItemCheckType(inv[sel + (10 * invPage)]) == "ITEM_PLOT")
                {
                    scrSfx(soundMenuNope, 50);
                    scrDrawTextBoxSplit(scrString("shop_plot_item"));
                    
                    with (oTextBox)
                        height = 48;
                    
                    skipFrame = true;
                }
                else
                {
                    currItem = inv[sel + (10 * invPage)];
                    
                    if (currItem != "")
                    {
                        scrSfx(soundMenuSubSelect, 50);
                        substate = 3;
                        scrDrawTextBoxOpenedSplit(scrStringVal("shop_sell_check", scr12_ItemGetName(currItem)));
                        scr12_SetTextBoxYesNo(id, true);
                        yesNo = -1;
                    }
                }
            }
            else if (fire1pressed)
            {
                scrSfx(soundMenuSubExit, 50);
                sel = 1;
                substate = 0;
            }
        }
        else if (substate == 3)
        {
            if (yesNoWaiting && yesNo != -1)
            {
                if (yesNo == 0)
                {
                    var _teethAdd = floor(scr12_ItemGetVal(currItem, 1) / 2);
                    scr12_TeethGet(_teethAdd, true);
                    inv[sel + (10 * invPage)] = "";
                }
                
                yesNoWaiting = false;
                yesNo = -1;
                substate = 2;
                skipFrame = true;
            }
        }
    }
}
else if (state == GAMESTATE_BANK)
{
    scrGetInput(0);
    
    if (substate == 0)
    {
        scr12_MenuMoveCheck(2, true);
        var _exit = false;
        
        if (fire2pressed)
        {
            if (sel == 0)
            {
                scrSfx(soundMenuSubEnter, 50);
                substate = 1;
            }
            else if (sel == 1)
            {
                scrSfx(soundMenuSubEnter, 50);
                substate = 2;
            }
            else if (sel == 2)
            {
                _exit = true;
            }
            
            sel = 0;
        }
        else if (fire1pressed)
        {
            _exit = true;
        }
        
        if (_exit)
        {
            scrSfx(soundMenuSubExit, 50);
            state = 0;
            skipFrame = true;
        }
    }
    else if (substate == 1)
    {
        scr12_MenuMoveCheck(4, false);
        
        if (fire2pressed)
        {
            if (sel == 0)
                n = 10;
            else if (sel == 1)
                n = 100;
            else if (sel == 2)
                n = 1000;
            else if (sel == 3)
                n = 10000;
            else
                n = teeth;
            
            if (bankBalance >= bankMax)
            {
                scrSfx(soundMenuNope, 50);
                scrDrawTextBoxOpenedSplit(scrString("bank_full"));
                
                with (oTextBox)
                    height = 48;
                
                skipFrame = true;
            }
            else if (n <= teeth)
            {
                scrSfx(soundTeethTransaction, 60);
                teeth -= n;
                bankBalance += n;
                
                if (bankBalance > bankMax)
                {
                    scr12_TeethGet(bankBalance - bankMax, false);
                    bankBalance = bankMax;
                    scrDrawTextBoxOpenedSplit(scrString("bank_full_return"));
                    
                    with (oTextBox)
                        height = 48;
                    
                    skipFrame = true;
                }
                else
                {
                    scrDrawTextBoxOpenedSplit(scrString("bank_thank_you"));
                    
                    with (oTextBox)
                        height = 48;
                    
                    skipFrame = true;
                }
            }
            else
            {
                scrSfx(soundMenuNope, 50);
                scrDrawTextBoxOpenedSplit(scrString("no_teeth"));
                
                with (oTextBox)
                    height = 48;
                
                skipFrame = true;
            }
        }
        else if (fire1pressed)
        {
            scrSfx(soundMenuSubExit, 50);
            sel = 0;
            substate = 0;
        }
    }
    else if (substate == 2)
    {
        scr12_MenuMoveCheck(4, false);
        
        if (fire2pressed)
        {
            if (sel == 0)
                n = 10;
            else if (sel == 1)
                n = 100;
            else if (sel == 2)
                n = 1000;
            else if (sel == 3)
                n = 10000;
            else
                n = bankBalance;
            
            if (teeth >= 999999)
            {
                scrSfx(soundMenuNope, 50);
                scrDrawTextBoxOpenedSplit(scrString("bank_purse_full"));
                
                with (oTextBox)
                    height = 48;
                
                skipFrame = true;
            }
            else if (bankBalance == 0)
            {
                scrSfx(soundMenuNope, 50);
                scrDrawTextBoxOpenedSplit(scrString("bank_empty"));
                
                with (oTextBox)
                    height = 48;
                
                skipFrame = true;
            }
            else
            {
                scrSfx(soundTeethTransaction, 60);
                n = min(n, bankBalance);
                
                if ((teeth + n) > 999999)
                    n = 999999 - teeth;
                
                bankBalance -= n;
                teeth += n;
                scrDrawTextBoxOpenedSplit(scrString("bank_thank_you"));
                
                with (oTextBox)
                    height = 48;
                
                skipFrame = true;
            }
        }
        else if (fire1pressed)
        {
            scrSfx(soundMenuSubExit, 50);
            sel = 1;
            substate = 0;
            skipFrame = true;
        }
    }
}
else if (state == GAMESTATE_TRAIN)
{
    if (!instance_exists(oTextBox))
    {
        scrGetInput(0);
        
        if (substate == 0)
        {
        }
        else if (substate == 1)
        {
            scr12_MenuMoveCheck(2, false);
            
            if (fire2pressed)
            {
                if (o12__Game.area == 29)
                {
                    if (sel == 0)
                    {
                        trainDestination = 1;
                        n = 40;
                    }
                    else if (sel == 1)
                    {
                        trainDestination = 2;
                        n = 80;
                    }
                    else if (sel == 2)
                    {
                        trainDestination = 3;
                        n = 120;
                    }
                }
                else if (o12__Game.area == 37)
                {
                    if (sel == 0)
                    {
                        trainDestination = 0;
                        n = 40;
                    }
                    else if (sel == 1)
                    {
                        trainDestination = 2;
                        n = 40;
                    }
                    else if (sel == 2)
                    {
                        trainDestination = 3;
                        n = 80;
                    }
                }
                else if (o12__Game.area == 46)
                {
                    if (sel == 0)
                    {
                        trainDestination = 0;
                        n = 80;
                    }
                    else if (sel == 1)
                    {
                        trainDestination = 1;
                        n = 40;
                    }
                    else if (sel == 2)
                    {
                        trainDestination = 3;
                        n = 40;
                    }
                }
                else if (o12__Game.area == 89)
                {
                    if (sel == 0)
                    {
                        trainDestination = 0;
                        n = 120;
                    }
                    else if (sel == 1)
                    {
                        trainDestination = 1;
                        n = 80;
                    }
                    else if (sel == 2)
                    {
                        trainDestination = 2;
                        n = 40;
                    }
                }
                
                scrSfx(soundMenuNope, 50);
                
                if (rideHorse > 0)
                {
                    scrDrawTextBoxOpenedSplit(scrString("train_no_horses"));
                    
                    with (oTextBox)
                        height = 48;
                    
                    skipFrame = true;
                    trainDestination = -1;
                }
                else if (trainDestination == 0 && storyHornHead < 2)
                {
                    scrDrawTextBoxOpenedSplit(scrString("train_santonio_cant"));
                    
                    with (oTextBox)
                        height = 48;
                    
                    skipFrame = true;
                    trainDestination = -1;
                }
                else if (trainDestination == 1 && storyHornHead < 2)
                {
                    scrDrawTextBoxOpenedSplit(scrString("train_heston_cant"));
                    
                    with (oTextBox)
                        height = 48;
                    
                    skipFrame = true;
                    trainDestination = -1;
                }
                else if (trainDestination == 2 && storyRobbers < 1)
                {
                    scrDrawTextBoxOpenedSplit(scrString("train_auster_cant"));
                    
                    with (oTextBox)
                        height = 48;
                    
                    skipFrame = true;
                    trainDestination = -1;
                }
                else if (trainDestination == 3 && story < 15)
                {
                    scrDrawTextBoxOpenedSplit(scrString("train_lawbuck_cant"));
                    
                    with (oTextBox)
                        height = 48;
                    
                    skipFrame = true;
                    trainDestination = -1;
                }
                else if (n <= teeth)
                {
                    scr12_MuteBGM();
                    scrSfx(soundShopBuy, 60);
                    teeth -= n;
                    scrDrawTextBoxOpenedSplit(scrString("train_enjoy"));
                    
                    with (oTextBox)
                        height = 48;
                    
                    with (party[0])
                        warpText = true;
                    
                    sel = 0;
                    skipFrame = true;
                }
                else
                {
                    scrDrawTextBoxOpenedSplit(scrString("no_teeth"));
                    
                    with (oTextBox)
                        height = 48;
                    
                    skipFrame = true;
                    trainDestination = -1;
                }
            }
            else if (fire1pressed)
            {
                scrSfx(soundMenuSubExit, 50);
                sel = 0;
                state = 0;
                skipFrame = true;
            }
        }
    }
}
