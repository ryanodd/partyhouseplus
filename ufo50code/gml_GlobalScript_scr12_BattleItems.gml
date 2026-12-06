function scr12_BattleItems()
{
    var obj = -4;
    
    if (substate == GAMESTATE_BATTLE_PLAYER_SELECT_ITEM)
    {
        scr12_MenuMoveCheck(10, true);
        
        if (fire2pressed)
        {
            if (sel == 10)
            {
                scrSfx(soundMenuPage, 50);
                invPage = scrWrap(invPage + 1, 2);
                sel = 0;
            }
            else
            {
                var _slot = sel + (10 * invPage);
                var _player = party[currPlayer];
                _player.item = inv[_slot];
                _player.itemSlot = _slot;
                var _itemType = scr12_ItemCheckType(_player.item);
                
                if (_itemType == "ITEM_ATTACK")
                {
                    scrSfx(soundMenuSubSelect, 50);
                    prevSel = sel;
                    sel = 0;
                    n = 0;
                    
                    while (enemies[n] == -4)
                    {
                        n += 1;
                        
                        if (n > 7)
                            n = 0;
                    }
                    
                    o12_Hand.x = viewx;
                    o12_Hand.y = viewy;
                    
                    with (o12_Hand)
                    {
                        var _nearestEnemy = instance_nearest(x, y, o12_battleEnemy);
                        x = _nearestEnemy.x - 16;
                        y = _nearestEnemy.y + (_nearestEnemy.sprite_height / 2);
                        target = _nearestEnemy;
                        visible = true;
                    }
                    
                    prevSubstate = substate;
                    substate = GAMESTATE_BATTLE_SELECT_TARGET_ENEMY;
                }
                else if (_itemType == "ITEM_HEAL")
                {
                    scrSfx(soundMenuSubSelect, 50);
                    prevSel = sel;
                    sel = 0;
                    substate = GAMESTATE_BATTLE_PLAYER_ITEM_SELECT_TARGET_PLAYER;
                }
                else
                {
                    if (_itemType != "NONE")
                        scrSfx(soundMenuNope, 50);
                    
                    _player.item = "";
                }
            }
        }
        else if (fire1pressed)
        {
            scrSfx(soundMenuSubExit, 50);
            sel = origSel;
            substate = GAMESTATE_BATTLE_SELECT_ACTION;
        }
    }
    else if (substate == GAMESTATE_BATTLE_PLAYER_ITEM_SELECT_TARGET_PLAYER)
    {
        scr12_MenuMoveCheck(3, false, 2);
        
        if (instance_exists(o12_Hand))
        {
            o12_Hand.visible = true;
            o12_Hand.faceLeft = true;
            
            if (sel == currPlayer)
                o12_Hand.x = viewx + 1 + 64 + 80;
            else
                o12_Hand.x = viewx + 1 + 64 + 40;
            
            o12_Hand.y = viewy + 24 + (40 * sel);
        }
        
        if (fire2pressed)
        {
            scrSfx(soundBattleActionSet, 60);
            inv[prevSel + (10 * invPage)] = "";
            o12_Hand.visible = false;
            battleParty[currPlayer].state = 2;
            battleParty[currPlayer].useItem = true;
            party[currPlayer].target = sel;
            currPlayer += 1;
            substate = GAMESTATE_BATTLE_GET_NEXT_PLAYER;
        }
        else if (fire1pressed)
        {
            scrSfx(soundMenuSubExit, 50);
            o12_Hand.visible = false;
            sel = prevSel;
            substate = GAMESTATE_BATTLE_PLAYER_SELECT_ITEM;
        }
    }
    else if (substate == GAMESTATE_BATTLE_PLAYER_USE_ITEM)
    {
        if (battleParty[currPlayer].state == 11)
        {
            var player = party[currPlayer];
            var _item = player.item;
            str1 = "";
            
            if (_item == "LASSO")
            {
                scrSfx(soundAttackLasso, 60);
                miscCount = 0;
                miscCount2 = 0;
                var enemy = enemies[battleParty[currPlayer].target];
                
                if (enemy == -4)
                    enemy = instance_nearest(battleParty[currPlayer].x, battleParty[currPlayer].y, o12_battleEnemy);
                
                obj = instance_create(battleParty[currPlayer].x, battleParty[currPlayer].y, o12_Lasso);
                obj.lassoTarget = enemy;
                obj.direction = point_direction(obj.x, obj.y, enemy.x + (enemy.sprite_width / 2), enemy.y + (enemy.sprite_height / 2));
                obj.speed = 8;
                m = rand(1, 100);
                
                if (((enemy.evd + floor(enemy.def / 2)) - player.level) < m)
                {
                    enemy.stunned = true;
                    str1 = scrStringVal("battle_lasso_tied_up", scr12_EnemyGetName(enemy.name));
                }
                else
                {
                    str1 = scrStringVal("battle_lasso_harder", scr12_EnemyGetName(enemy.name));
                    enemy.evd -= 8;
                }
                
                var _str0 = "";
                
                if (global.language == global.LANG_JAPANESE)
                    _str0 = scrStringVal("battle_uses_on", player.name, scr12_EnemyGetName(enemy.name), scr12_ItemGetName(_item));
                else
                    _str0 = scrStringVal("battle_uses_on", player.name, scr12_ItemGetName(_item), scr12_EnemyGetName(enemy.name));
                
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, _str0, str1, "");
            }
            else
            {
                target = party[player.target];
                
                if (_item == "BANDAGE" || _item == "HERB" || _item == "OINTMENT" || _item == "MEDKIT" || _item == "BANDHALF" || _item == "HERBHALF" || _item == "OINTHALF" || _item == "MEDHALF")
                {
                    scrSfx(soundHeal, 60);
                    
                    if (target.hp < 1)
                    {
                        str1 = scrStringVal("battle_already_dead", target.name);
                    }
                    else
                    {
                        if (_item == "OINTMENT")
                            n = rand(40, 80);
                        else if (_item == "OINTHALF")
                            n = rand(40, 80);
                        else if (_item == "MEDKIT")
                            n = rand(200, 300);
                        else if (_item == "MEDHALF")
                            n = rand(200, 300);
                        else
                            n = rand(10, 20);
                        
                        n += (player.perkDOC * n);
                        n = min(n, target.hpMax - target.hp);
                        target.hp += n;
                        
                        if ((_item == "MEDKIT" || _item == "MEDHALF") && battleParty[player.target].stunned)
                        {
                            battleParty[player.target].stunned = false;
                            battleParty[player.target].blind = false;
                            str1 = scrStringVal("battle_heal_can_move", target.name);
                        }
                        else if ((_item == "OINTMENT" || _item == "MEDKIT" || _item == "OINTHALF" || _item == "MEDHALF") && battleParty[player.target].blind)
                        {
                            battleParty[player.target].blind = false;
                            str1 = scrStringVal("battle_heal_can_see", target.name);
                        }
                        else
                        {
                            str1 = scrStringVal("battle_heal", target.name, n);
                        }
                        
                        obj = instance_create(battleParty[player.target].x + rand(0, 16), battleParty[player.target].y + rand(0, 48), o12_battleDamage);
                        obj.type = 1;
                        obj.val = n;
                        
                        if (_item == "MEDKIT" && player.perkDOC > 2)
                        {
                            inv[player.itemSlot] = "MEDHALF";
                        }
                        else if (_item == "MEDHALF" && player.perkDOC > 2)
                        {
                            inv[player.itemSlot] = "OINTMENT";
                        }
                        else if (_item == "OINTMENT" && player.perkDOC > 1)
                        {
                            inv[player.itemSlot] = "OINTHALF";
                        }
                        else if ((_item == "BANDAGE" || _item == "HERB") && player.perkDOC > 0)
                        {
                            if (_item == "BANDAGE")
                                inv[player.itemSlot] = "BANDHALF";
                            else if (_item == "HERB")
                                inv[player.itemSlot] = "HERBHALF";
                        }
                    }
                }
                else if (_item == "HOLYWATER")
                {
                    scrSfx(soundRevive, 60);
                    
                    if (target.hp > 0)
                    {
                        str1 = scrStringVal("battle_did_not_need_it", target.name);
                    }
                    else
                    {
                        n = 1;
                        
                        if (player.perkDOC > 0)
                            n = player.perkDOC * ceil(target.hpMax / 8);
                        
                        target.hp = n;
                        str1 = scrStringVal("battle_revive", target.name);
                        obj = instance_create(battleParty[player.target].x + rand(0, 16), battleParty[player.target].y + rand(0, 48), o12_battleDamage);
                        obj.type = 1;
                        obj.val = n;
                    }
                }
                else if (_item == "ROOTBEER" || _item == "COFFEE" || _item == "MINTLEAF" || _item == "P.PEAR")
                {
                    scrSfx(soundSPRestore, 60);
                    
                    if (_item == "COFFEE")
                        n = 999;
                    else
                        n = rand(20, 30);
                    
                    if ((target.sp + n) > target.spMax)
                        n = target.spMax - target.sp;
                    
                    target.sp += n;
                    str1 = scrStringVal("battle_recover_sp", target.name, n);
                    obj = instance_create(battleParty[player.target].x + rand(0, 16), battleParty[player.target].y + rand(0, 48), o12_battleDamage);
                    obj.type = 1;
                    obj.val = n;
                }
                else if (_item == "ANTIDOTE" || _item == "ANTIHALF")
                {
                    if (player.perkDOC > 1 && _item == "ANTIDOTE")
                        inv[player.itemSlot] = "ANTIHALF";
                    
                    if (!battleParty[player.target].poisoned)
                    {
                        str1 = scrStringVal("battle_did_not_need_it", target.name);
                    }
                    else
                    {
                        battleParty[player.target].poisoned = false;
                        str1 = scrStringVal("battle_cured", target.name);
                    }
                }
                
                if (global.language == global.LANG_JAPANESE)
                    scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_uses_on", player.name, target.name, scr12_ItemGetName(_item)), str1, "");
                else
                    scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_uses_on", player.name, scr12_ItemGetName(_item), target.name), str1, "");
            }
            
            party[currPlayer].item = "";
            player.moved = true;
            substate = GAMESTATE_BATTLE_WAIT_FOR_TEXT_BOX_TO_DISAPPEAR;
        }
    }
}
