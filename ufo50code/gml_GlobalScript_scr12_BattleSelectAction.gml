function scr12_BattleSelectAction()
{
    if (party[currPlayer].perkDOG >= 1 || battleParty[currPlayer].berserk)
    {
        if (battleParty[currPlayer].state == 11)
        {
            sel = 0;
            battleParty[currPlayer].action = 0;
            battleParty[currPlayer].attackType = scr12_ItemCheckType(party[currPlayer].rightHand);
            
            if (battleParty[currPlayer].attackType == "NONE")
                battleParty[currPlayer].attackType = scr12_ItemCheckType(party[currPlayer].leftHand);
            
            target = instance_nearest(rand(camera_get_view_x(view_get_camera(0)) + 128, camera_get_view_x(view_get_camera(0)) + 128 + 256), rand(camera_get_view_y(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + 216), o12_battleEnemy);
            battleParty[currPlayer].target = target.battleID;
            o12_Hand.visible = false;
            battleParty[currPlayer].state = 2;
            currPlayer += 1;
            substate = GAMESTATE_BATTLE_GET_NEXT_PLAYER;
        }
        
        exit;
    }
    
    var _selPrev = sel;
    
    if (pressLeft)
    {
        if (sel != 0 && sel != 3)
            sel -= 1;
    }
    else if (pressRight)
    {
        if (sel != 2 && sel != 4)
            sel += 1;
    }
    else if (pressUp)
    {
        if (sel > 2)
            sel -= 3;
    }
    else if (pressDown)
    {
        if (sel == 2)
            sel = 4;
        else if (sel < 2)
            sel += 3;
    }
    
    if (sel != _selPrev)
        scrSfx(soundMenuNavi, 30);
    
    if (instance_exists(o12_Hand))
    {
        o12_Hand.visible = true;
        o12_Hand.faceLeft = false;
        
        if (sel < 3)
        {
            o12_Hand.x = (viewx - 2) + 8 + (80 * sel);
            o12_Hand.y = (viewyBot - 48) + 10;
        }
        else
        {
            o12_Hand.x = (viewx - 2) + 8 + (80 * (sel - 3));
            o12_Hand.y = (viewyBot - 48) + 11 + 16;
        }
    }
    
    if (fire2pressed)
    {
        origSel = sel;
        
        if (sel == 0)
        {
            battleParty[currPlayer].action = 0;
            battleParty[currPlayer].attackType = scr12_ItemCheckType(party[currPlayer].rightHand);
            
            if (battleParty[currPlayer].attackType == "NONE")
                battleParty[currPlayer].attackType = scr12_ItemCheckType(party[currPlayer].leftHand);
            
            if (battleParty[currPlayer].reload)
            {
                scrSfx(soundBattleActionSet, 60);
                o12_Hand.visible = false;
                battleParty[currPlayer].state = 2;
                currPlayer += 1;
                substate = 500;
            }
            else
            {
                scrSfx(soundMenuSubSelect, 50);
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
                    obj = instance_nearest(x, y, o12_battleEnemy);
                    x = obj.x - 16;
                    y = obj.y + (obj.sprite_height / 2);
                    target = obj;
                }
                
                substate = 1;
            }
        }
        else if (sel == 1)
        {
            scrSfx(soundBattleActionSet, 60);
            o12_Hand.visible = false;
            battleParty[currPlayer].action = sel;
            battleParty[currPlayer].state = 2;
            battleParty[currPlayer].attackType = "X";
            currPlayer += 1;
            substate = GAMESTATE_BATTLE_GET_NEXT_PLAYER;
        }
        else if (sel == 2)
        {
            scrSfx(soundBattleActionSet, 60);
            o12_Hand.visible = false;
            battleParty[currPlayer].action = sel;
            battleParty[currPlayer].state = 2;
            battleParty[currPlayer].attackType = "X";
            currPlayer += 1;
            substate = GAMESTATE_BATTLE_GET_NEXT_PLAYER;
        }
        else if (sel == 3)
        {
            scrSfx(soundMenuSubEnter, 50);
            o12_Hand.visible = false;
            battleParty[currPlayer].action = sel;
            battleParty[currPlayer].attackType = "X";
            substate = 300;
            sel = 0;
        }
        else if (sel == 4)
        {
            scrSfx(soundMenuSubEnter, 50);
            o12_Hand.visible = false;
            battleParty[currPlayer].action = sel;
            battleParty[currPlayer].attackType = "X";
            substate = GAMESTATE_BATTLE_PLAYER_SELECT_ITEM;
            sel = 0;
            invPage = 0;
        }
    }
    else if (fire1pressed)
    {
        if (currPlayer > 0)
        {
            var _backedUp = false;
            
            if (party[currPlayer - 1].hp < 1 || battleParty[currPlayer - 1].stunned || battleParty[currPlayer - 1].berserk || party[currPlayer - 1].perkDOG > 0)
            {
                if (currPlayer > 1)
                {
                    if (party[currPlayer - 2].hp < 1 || battleParty[currPlayer - 2].berserk || party[currPlayer - 2].perkDOG > 0)
                    {
                        if (currPlayer == 2)
                        {
                        }
                        else if (party[0].hp < 1 || battleParty[0].berserk || party[0].perkDOG > 0)
                        {
                        }
                        else
                        {
                            battleParty[currPlayer].state = BCHAR_STATE_MOVE_BACK;
                            currPlayer = 0;
                            battleParty[currPlayer].state = BCHAR_STATE_MOVE_FORWARD;
                            _backedUp = true;
                            sel = 0;
                        }
                    }
                    else
                    {
                        battleParty[currPlayer].state = BCHAR_STATE_MOVE_BACK;
                        currPlayer -= 2;
                        battleParty[currPlayer].state = BCHAR_STATE_MOVE_FORWARD;
                        _backedUp = true;
                        sel = 0;
                    }
                }
                else
                {
                }
            }
            else
            {
                scrSfx(soundBattleActionUndo, 50);
                battleParty[currPlayer].state = BCHAR_STATE_MOVE_BACK;
                currPlayer -= 1;
                battleParty[currPlayer].state = BCHAR_STATE_MOVE_FORWARD;
                _backedUp = true;
                sel = 0;
            }
            
            if (party[currPlayer].item != "")
            {
                inv[party[currPlayer].itemSlot] = party[currPlayer].item;
                party[currPlayer].item = "";
            }
            
            if (_backedUp)
            {
                battleParty[currPlayer].useItem = false;
                battleParty[currPlayer].useSkill = false;
                battleParty[currPlayer].run = false;
                battleParty[currPlayer].defend = false;
            }
        }
    }
}
