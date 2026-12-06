if (keyboard_check_pressed(vk_tab))
    debugOn = !debugOn;

if (!debugOn)
    exit;

switch (gameState)
{
    case UnknownEnum.Value_0:
    case UnknownEnum.Value_3:
    case UnknownEnum.Value_4:
        if (keyboard_check_pressed(ord("1")))
        {
            if (keyboard_check(vk_shift))
            {
                statSTR -= 5;
                statCON -= 5;
                statWIS -= 5;
                hpMax -= 16;
                mpMax = 32 + ((statWIS - 5) * 5);
                stamMax = 32 + ((statCON - 5) * 5);
            }
            else
            {
                statSTR += 5;
                statCON += 5;
                statWIS += 5;
                hpMax += 16;
                mpMax = 32 + ((statWIS - 5) * 5);
                stamMax = 32 + ((statCON - 5) * 5);
            }
        }
        
        if (keyboard_check(vk_shift) && (keyboard_check_pressed(ord("2")) || keyboard_check_pressed(ord("3")) || keyboard_check_pressed(ord("4")) || keyboard_check_pressed(ord("5"))))
        {
            instance_destroy(o35__EnemyMap);
            
            with (instance_create(0, 0, o35__EnemyMap))
            {
                if (keyboard_check_pressed(ord("5")))
                {
                    mx = o35_Game.pX + lengthdir_x(2, o35_Game.pDir);
                    my = o35_Game.pY + lengthdir_y(2, o35_Game.pDir);
                    mobCreatures[0] = [2, o35_eOrc, o35_eOrc];
                    mobCreatures[1] = [0];
                    mobType = 0;
                    mobMove = 2;
                    si = 0;
                }
                else
                {
                    mx = o35_Game.pX + lengthdir_x(1, o35_Game.pDir);
                    my = o35_Game.pY + lengthdir_y(1, o35_Game.pDir);
                    mobCreatures[0] = [1, keyboard_check_pressed(ord("2")) ? o35_ePhantomKnight : (keyboard_check_pressed(ord("3")) ? o35_eBroodQueen : o35_eAbyssLord)];
                    mobCreatures[1] = [0];
                    scrBGM(keyboard_check_pressed(ord("2")) ? o35_Game.stageBGM[0] : (keyboard_check_pressed(ord("3")) ? o35_Game.stageBGM[1] : o35_Game.stageBGM[2]), true);
                    o35_Game.currentEnviron = keyboard_check_pressed(ord("2")) ? 0 : (keyboard_check_pressed(ord("3")) ? 1 : 2);
                    mobType = 5;
                    mobMove = 0;
                    si = 42;
                }
                
                scr35_UpdateVision();
            }
        }
        else
        {
            if (keyboard_check_pressed(ord("2")))
                descending = 60;
            
            if (keyboard_check_pressed(ord("3")))
            {
                maxInventory = 10;
                
                with (o35_DroppedItem)
                {
                    if (ox == o35_Game.pX && oy == o35_Game.pY)
                        instance_destroy();
                }
                
                var _itemdrop = [UnknownEnum.Value_11, UnknownEnum.Value_49, UnknownEnum.Value_43, UnknownEnum.Value_46, UnknownEnum.Value_44, UnknownEnum.Value_41];
                
                for (var i = 0; i < array_length(_itemdrop); i++)
                {
                    with (instance_create(0, 0, o35_DroppedItem))
                    {
                        si = 44;
                        ox = o35_Game.pX;
                        oy = o35_Game.pY;
                        itemIs = _itemdrop[i];
                        itemTraits = scr35_EquipmentTraits(itemIs);
                        itemName = itemTraits[0];
                        itemCount = 1;
                        interactName[0] = scrStringFormat(scrString("item_take"), itemName);
                        visible = true;
                        depth = -10;
                    }
                }
            }
            
            if (keyboard_check_pressed(ord("4")))
            {
                maxInventory = 10;
                
                with (o35_DroppedItem)
                {
                    if (ox == o35_Game.pX && oy == o35_Game.pY)
                        instance_destroy();
                }
                
                var _itemdrop = [UnknownEnum.Value_50, UnknownEnum.Value_51, UnknownEnum.Value_53, UnknownEnum.Value_47, UnknownEnum.Value_33, UnknownEnum.Value_38];
                
                for (var i = 0; i < array_length(_itemdrop); i++)
                {
                    with (instance_create(0, 0, o35_DroppedItem))
                    {
                        si = 44;
                        ox = o35_Game.pX;
                        oy = o35_Game.pY;
                        itemIs = _itemdrop[i];
                        itemTraits = scr35_EquipmentTraits(itemIs);
                        itemName = itemTraits[0];
                        itemCount = 1;
                        interactName[0] = scrStringFormat(scrString("item_take"), itemName);
                        visible = true;
                        depth = -10;
                    }
                }
            }
        }
        
        if (keyboard_check_pressed(ord("5")))
        {
            maxInventory = 10;
            
            with (o35_DroppedItem)
            {
                if (ox == o35_Game.pX && oy == o35_Game.pY)
                    instance_destroy();
            }
            
            var _itemdrop = [UnknownEnum.Value_10, UnknownEnum.Value_8, UnknownEnum.Value_32, UnknownEnum.Value_13, UnknownEnum.Value_25, UnknownEnum.Value_29, UnknownEnum.Value_31];
            
            for (var i = 0; i < array_length(_itemdrop); i++)
            {
                with (instance_create(0, 0, o35_DroppedItem))
                {
                    si = 44;
                    ox = o35_Game.pX;
                    oy = o35_Game.pY;
                    itemIs = _itemdrop[i];
                    itemTraits = scr35_EquipmentTraits(itemIs);
                    itemName = itemTraits[0];
                    itemCount = 1;
                    interactName[0] = scrStringFormat(scrString("item_take"), itemName);
                    visible = true;
                    depth = -10;
                }
            }
        }
        
        if (keyboard_check_pressed(ord("6")))
        {
            var _tries = 0;
            var _inv = ds_map_find_value(o35_Game.myInventory, "ITEM_LIST");
            var _marked = [];
            
            for (var i = 0; i < ds_list_size(_inv); i++)
                array_push(_marked, ds_list_find_value(_inv, i));
            
            for (var i = 0; i < array_length(_marked); i++)
                scr35_PlayerHasItem(_marked[i], -1, 100);
            
            scr35_PlayerHasItem(UnknownEnum.Value_0, 1, 100);
            scr35_PlayerHasItem(UnknownEnum.Value_14, 1, 100);
            scr35_PlayerHasItem(UnknownEnum.Value_26, 1, 100);
            ds_map_set(myInventory, "WEAPON", UnknownEnum.Value_0);
            ds_map_set(myInventory, "ARMOR", UnknownEnum.Value_14);
            ds_map_set(myInventory, "SHIELD", UnknownEnum.Value_26);
            ds_map_set(myInventory, "ACCESSORY", -1);
            ds_map_set(myInventory, "EQUIPPED_SELECTION", [0, 1, 2, -1]);
        }
        
        if (keyboard_check_pressed(ord("7")))
        {
            scr35_PlayerHasItem(UnknownEnum.Value_40, 1, 100);
            
            with (o35_iCrone)
                event_user(1);
        }
        
        if (keyboard_check_pressed(ord("K")))
        {
            if (!keyboard_check(vk_shift))
                o35_Game.redKnightEncounters = min(3, o35_Game.redKnightEncounters + 1);
            else
                o35_Game.redKnightEncounters = max(0, o35_Game.redKnightEncounters - 1);
            
            with (o35_iRedKnight)
            {
                talkMode = 0;
                wasEncountered = false;
                dialogOption = o35_Game.redKnightEncounters;
            }
        }
        
        break;
    
    case UnknownEnum.Value_1:
        if (keyboard_check_pressed(ord("1")))
        {
            hp = hpMax;
            mp = mpMax;
            stam = stamMax;
        }
        
        if (keyboard_check_pressed(ord("9")))
        {
            if (instance_exists(o35__Enemy))
            {
                with (o35__Enemy)
                {
                    hp = 0;
                    
                    if (object_index == o35_eAbyssLord)
                        hp = 1;
                }
            }
        }
        
        break;
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_3 = 3,
    Value_4,
    Value_8 = 8,
    Value_10 = 10,
    Value_11,
    Value_13 = 13,
    Value_14,
    Value_25 = 25,
    Value_26,
    Value_29 = 29,
    Value_31 = 31,
    Value_32,
    Value_33,
    Value_38 = 38,
    Value_40 = 40,
    Value_41,
    Value_43 = 43,
    Value_44,
    Value_46 = 46,
    Value_47,
    Value_49 = 49,
    Value_50,
    Value_51,
    Value_53 = 53
}
