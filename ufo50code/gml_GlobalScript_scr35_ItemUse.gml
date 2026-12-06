function scr35_ItemUse(arg0)
{
    var __inv = arg0;
    var _remove = false;
    var _interacted = false;
    
    switch (__inv)
    {
        case UnknownEnum.Value_40:
            _interacted = true;
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "item_gem_inspect");
            break;
        
        case UnknownEnum.Value_39:
            _interacted = true;
            var _unlock = false;
            
            with (o35_iDoor)
            {
                if (ox == (other.pX + lengthdir_x(1, other.pDir)) && oy == (other.pY + lengthdir_y(1, other.pDir)))
                {
                    if (locked)
                    {
                        with (o35_Game)
                            scrSfx(soundDoorUnlock, 50);
                        
                        _unlock = true;
                        scr35_PlayerHasItem(UnknownEnum.Value_39, -1, 1);
                        o35_Game.map[ox][oy] = "4";
                        locked = false;
                        interactName[0] = scrString("env_door_open_prompt");
                        scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "env_door_unlock");
                    }
                }
            }
            
            if (_unlock == false)
            {
                scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "item_key_use_nodoor");
            }
            else
            {
                gameState = UnknownEnum.Value_0;
                moved = true;
            }
            
            break;
        
        case UnknownEnum.Value_37:
            with (o35_Game)
                scrSfx(soundHeal, 50);
            
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "item_potion_red_drink");
            _interacted = true;
            _remove = true;
            hp = min(hp + 40, hpMax);
            gameState = UnknownEnum.Value_0;
            moved = true;
            break;
        
        case UnknownEnum.Value_33:
            with (o35_Game)
                scrSfx(soundMiscBuff, 50);
            
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "item_potion_black_drink");
            _interacted = true;
            _remove = true;
            isPowerful = 20;
            gameState = UnknownEnum.Value_0;
            moved = true;
            break;
        
        case UnknownEnum.Value_35:
            with (o35_Game)
                scrSfx(soundMiscBuff, 50);
            
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "item_potion_gray_drink");
            _interacted = true;
            _remove = true;
            shieldUnbreakable = true;
            gameState = UnknownEnum.Value_0;
            moved = true;
            break;
        
        case UnknownEnum.Value_36:
            with (o35_Game)
                scrSfx(soundMiscBuff, 50);
            
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "item_potion_green_drink");
            _interacted = true;
            _remove = true;
            isHasted = 20;
            gameState = UnknownEnum.Value_0;
            moved = true;
            break;
        
        case UnknownEnum.Value_34:
            with (o35_Game)
                scrSfx(soundMiscBuff, 50);
            
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "item_potion_blue_drink");
            _interacted = true;
            _remove = true;
            stam = stamMax;
            mp = mpMax;
            gameState = UnknownEnum.Value_0;
            moved = true;
            break;
        
        case UnknownEnum.Value_38:
            with (o35_Game)
                scrSfx(soundMiscBuff, 50);
            
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "item_potion_yellow_drink");
            _interacted = true;
            _remove = true;
            hasInitiative = true;
            gameState = UnknownEnum.Value_0;
            moved = true;
            break;
        
        case UnknownEnum.Value_42:
            with (o35_Game)
                scrSfx(soundHeal, 50);
            
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "item_rat_heart_use");
            _interacted = true;
            _remove = true;
            hp = min(hp + 10, hpMax);
            gameState = UnknownEnum.Value_0;
            moved = true;
            break;
        
        case UnknownEnum.Value_50:
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "item_insect_warp_use_1");
            _interacted = true;
            _remove = true;
            warping = true;
            warptoX = pX;
            warptoY = pY;
            gameState = UnknownEnum.Value_8;
            break;
        
        case UnknownEnum.Value_43:
            with (o35_Game)
                scrSfx(soundScareOff, 50);
            
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "item_bone_use");
            _interacted = true;
            _remove = true;
            
            with (o35__EnemyMap)
            {
                mapStunned = 4;
                
                if (mobType == 0 || mobType == 1)
                    instance_destroy();
            }
            
            gameState = UnknownEnum.Value_0;
            moved = true;
            break;
        
        case UnknownEnum.Value_49:
            _interacted = true;
            var _toss = 0;
            var _font = -4;
            
            with (o35_iFountainFake)
            {
                if (ox == other.pX && oy == other.pY)
                {
                    _toss = 1;
                    _font = id;
                }
            }
            
            with (o35_iFountain)
            {
                if (ox == other.pX && oy == other.pY)
                {
                    _toss = 2;
                    _font = id;
                }
            }
            
            moved = true;
            
            if (_toss)
            {
                scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "item_redcoin_use_fountain");
                _remove = true;
                _font.uses = 0;
                _font.si = 30;
                gameState = UnknownEnum.Value_11;
                stateBGM = 0;
                
                with (o35_Game)
                    scrSfx(soundSecret, 70, false);
                
                muteBGM();
                o35_Game.stageCount = 120;
                o35_Game.secret3 = 1;
                scrSaveGame(0);
                moved = false;
            }
            else
            {
                switch (scrChoose(0, 1))
                {
                    case 0:
                        scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "item_redcoin_use_tails");
                        
                        switch (scrChoose(0, 1, 2, 3, 4))
                        {
                            case 0:
                                with (o35_Game)
                                    scrSfx(soundPoison, 50);
                                
                                isPoisoned = 8;
                                break;
                            
                            case 1:
                                with (o35_Game)
                                    scrSfx(soundBurn, 50);
                                
                                isBurning = 5;
                                break;
                            
                            case 2:
                                for (var _dir = 0; _dir < 360; _dir += 90)
                                {
                                    if (!scr35_TileCheckSolid(map[pX + lengthdir_x(1, _dir)][pY + lengthdir_y(1, _dir)]))
                                    {
                                        with (instance_create(x, y, o35__EnemyMap))
                                        {
                                            mx = other.pX + lengthdir_x(1, _dir);
                                            my = other.pY + lengthdir_y(1, _dir);
                                            essenceDrop = false;
                                            itemDrop = -1;
                                        }
                                    }
                                }
                                
                                break;
                            
                            case 3:
                                break;
                            
                            case 4:
                                mp = floor(mp / 2);
                                break;
                        }
                        
                        break;
                    
                    case 1:
                        scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "item_redcoin_use_heads");
                        
                        switch (scrChoose(0, 1, 2, 3, 4))
                        {
                            case 0:
                                isShielded = 25;
                                break;
                            
                            case 1:
                                isPowerful = 15;
                                break;
                            
                            case 2:
                                isFlying = 5;
                                break;
                            
                            case 3:
                                break;
                            
                            case 4:
                                with (o35_Game)
                                    scrSfx(soundHeal, 50);
                                
                                hp = min(hp + 15, hpMax);
                                break;
                        }
                        
                        break;
                }
            }
            
            if (gameState != UnknownEnum.Value_11)
                gameState = UnknownEnum.Value_0;
            
            break;
        
        case UnknownEnum.Value_54:
            _interacted = true;
            var _placeGem = false;
            
            with (o35_iSetpiece)
            {
                if (ox == other.pX && oy == other.pY)
                    _placeGem = true;
            }
            
            if (!_placeGem)
            {
                scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "item_ruby_inspect");
                break;
            }
            else
            {
                scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "item_ruby_place");
                
                with (o35_iSetpiece)
                {
                    setpieceState += 1;
                    event_user(10);
                }
                
                _remove = true;
                
                if (!instance_exists(o35__Enemy))
                {
                    gameState = UnknownEnum.Value_0;
                    moved = true;
                }
            }
            
            break;
        
        case UnknownEnum.Value_55:
            _interacted = true;
            var _placeGem = false;
            
            with (o35_iSetpiece)
            {
                if (ox == other.pX && oy == other.pY)
                    _placeGem = true;
            }
            
            if (!_placeGem)
            {
                scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "item_emerald_inspect");
                break;
            }
            else
            {
                scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "item_emerald_place");
                
                with (o35_iSetpiece)
                {
                    setpieceState += 2;
                    event_user(10);
                }
                
                _remove = true;
                
                if (!instance_exists(o35__Enemy))
                {
                    gameState = UnknownEnum.Value_0;
                    moved = true;
                }
            }
            
            break;
        
        case UnknownEnum.Value_56:
            _interacted = true;
            var _placeGem = false;
            
            with (o35_iSetpiece)
            {
                if (ox == other.pX && oy == other.pY)
                    _placeGem = true;
            }
            
            if (!_placeGem)
            {
                scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "item_sapphire_inspect");
                break;
            }
            else
            {
                scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "item_sapphire_place");
                
                with (o35_iSetpiece)
                {
                    setpieceState += 4;
                    event_user(10);
                }
                
                _remove = true;
                
                if (!instance_exists(o35__Enemy))
                {
                    gameState = UnknownEnum.Value_0;
                    moved = true;
                }
            }
            
            break;
        
        case UnknownEnum.Value_41:
            with (o35_Game)
            {
                mute(soundEncounter);
                scrSfx(soundEnemyDamage[0], 50);
            }
            
            var _eq = ds_map_find_value(myInventory, "EQUIPPED_SELECTION");
            
            if (_eq[3] != inventorySelect)
                scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "item_tusk_use");
            
            moved = true;
            break;
        
        case UnknownEnum.Value_44:
            var _eq = ds_map_find_value(myInventory, "EQUIPPED_SELECTION");
            
            if (_eq[3] != inventorySelect)
                scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "item_slime_skull_use");
            
            moved = true;
            break;
        
        case UnknownEnum.Value_45:
            var _eq = ds_map_find_value(myInventory, "EQUIPPED_SELECTION");
            
            if (_eq[3] != inventorySelect)
                scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "item_hard_skull_use");
            
            moved = true;
            break;
        
        case UnknownEnum.Value_46:
            var _eq = ds_map_find_value(myInventory, "EQUIPPED_SELECTION");
            
            if (_eq[3] != inventorySelect)
                scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "item_ball_use");
            
            moved = true;
            break;
        
        case UnknownEnum.Value_47:
            var _eq = ds_map_find_value(myInventory, "EQUIPPED_SELECTION");
            
            if (_eq[3] != inventorySelect)
                scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "item_poison_sac_use");
            
            moved = true;
            break;
        
        case UnknownEnum.Value_51:
            _interacted = true;
            scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "item_insect_egg_use");
            gameState = UnknownEnum.Value_0;
            moved = true;
            break;
        
        case UnknownEnum.Value_52:
            var _eq = ds_map_find_value(myInventory, "EQUIPPED_SELECTION");
            
            if (_eq[3] != inventorySelect)
                scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "item_combat_larva_use");
            
            moved = true;
            break;
        
        case UnknownEnum.Value_53:
            var _eq = ds_map_find_value(myInventory, "EQUIPPED_SELECTION");
            
            if (_eq[3] != inventorySelect)
                scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "item_combat_bug_use");
            
            moved = true;
            break;
    }
    
    if (_remove)
    {
        var _inv = ds_map_find_value(myInventory, "ITEM_LIST");
        var _eq = ds_map_find_value(myInventory, "EQUIPPED_SELECTION");
        ds_list_delete(_inv, inventorySelect);
        inventorySelect = max(inventorySelect - 1, 0);
        
        if (_eq[0] > inventorySelect)
            _eq[0]--;
        
        if (_eq[1] > inventorySelect)
            _eq[1]--;
        
        if (_eq[2] > inventorySelect)
            _eq[2]--;
        
        if (_eq[3] > inventorySelect)
            _eq[3]--;
        
        ds_map_replace(myInventory, "EQUIPPED_SELECTION", _eq);
    }
    
    if (gameState == UnknownEnum.Value_11)
        inventorySelect = 0;
    
    return _interacted;
}

enum UnknownEnum
{
    Value_0,
    Value_8 = 8,
    Value_11 = 11,
    Value_33 = 33,
    Value_34,
    Value_35,
    Value_36,
    Value_37,
    Value_38,
    Value_39,
    Value_40,
    Value_41,
    Value_42,
    Value_43,
    Value_44,
    Value_45,
    Value_46,
    Value_47,
    Value_49 = 49,
    Value_50,
    Value_51,
    Value_52,
    Value_53,
    Value_54,
    Value_55,
    Value_56
}
