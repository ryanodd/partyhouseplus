viewx = camera_get_view_x(view_get_camera(0));
viewy = camera_get_view_y(view_get_camera(0));
viewxRight = viewx + 384;
viewyBot = viewy + 216;

if (state == GAMESTATE_BATTLE)
{
    scrGetInput(0);
    
    if (oGame.sprite_index == sFadeBlack && sprite_index != sFadeBlack)
    {
        sprite_index = sFadeBlack;
        currPlayer = 0;
        sel = 0;
        
        for (i = 0; i < numPlayers; i++)
        {
            battleParty[i] = instance_create(viewx + 64, viewy + 8 + (40 * i), o12_battleChar);
            battleParty[i].type = party[i].type;
            battleParty[i].partyID = i;
            battleParty[i].poisoned = party[i].poisoned;
            
            if (battleParty[i].type == 8)
                battleParty[i].protect = true;
            
            if (party[i].neck == "f FOCUS")
                battleParty[i].focus = true;
        }
        
        battleXP = 0;
        battleTeeth = 0;
        scr12_BattleSetupEnemies();
        instance_create(viewx, viewy, o12_Hand);
        substate = GAMESTATE_BATTLE_GET_NEXT_PLAYER;
    }
    else if (substate == GAMESTATE_BATTLE_SELECT_ACTION)
    {
        prevSubstate = 0;
        scr12_BattleSelectAction();
    }
    else if (substate == GAMESTATE_BATTLE_SELECT_TARGET_ENEMY)
    {
        if (instance_exists(o12_Hand))
        {
            o12_Hand.faceLeft = false;
            target = o12_Hand.target;
            var _xPrev = o12_Hand.x;
            var _yPrev = o12_Hand.y;
            
            if (pressLeft)
            {
                o12_Hand.x -= 32;
                
                with (o12_Hand)
                {
                    for (i = 0; i < 3; i++)
                    {
                        if (instance_place(x + 8, y, o12_battleEnemy) == -4)
                            x -= 32;
                        else
                            break;
                    }
                    
                    if ((x + 20) > (camera_get_view_x(view_get_camera(0)) + 192) && instance_place(x + 8, y, o12_battleEnemy) == -4)
                    {
                        if (y < (camera_get_view_y(view_get_camera(0)) + 108))
                            y += target.sprite_height;
                        else
                            y -= target.sprite_height;
                    }
                }
            }
            else if (pressRight)
            {
                o12_Hand.x += target.sprite_width;
                
                with (o12_Hand)
                {
                    for (i = 0; i < 3; i++)
                    {
                        if (instance_place(x + 8, y, o12_battleEnemy) == -4)
                            x += target.sprite_width;
                        else
                            break;
                    }
                    
                    if ((x + 20) < (camera_get_view_x(view_get_camera(0)) + 384) && instance_place(x + 8, y, o12_battleEnemy) == -4)
                    {
                        if (y < (camera_get_view_y(view_get_camera(0)) + 108))
                            y += target.sprite_height;
                        else
                            y -= target.sprite_height;
                    }
                }
            }
            else if (pressUp)
            {
                o12_Hand.y -= target.sprite_height;
            }
            else if (pressDown)
            {
                o12_Hand.y += target.sprite_height;
            }
            
            with (o12_Hand)
            {
                obj = instance_place(x + 8, y, o12_battleEnemy);
                
                if (!instance_exists(obj))
                    obj = instance_nearest(x + 16, y - 32, o12_battleEnemy);
                
                x = obj.x - 16;
                y = obj.y + (obj.sprite_height / 2);
                target = obj;
            }
            
            if (o12_Hand.x != _xPrev || o12_Hand.y != _yPrev)
                scrSfx(soundBattleTargetNavi, 30);
        }
        
        if (fire2pressed)
        {
            scrSfx(soundBattleActionSet, 60);
            
            if (party[currPlayer].item != "")
            {
                inv[prevSel + (10 * invPage)] = "";
                battleParty[currPlayer].useItem = true;
            }
            
            target = o12_Hand.target;
            battleParty[currPlayer].target = target.battleID;
            o12_Hand.visible = false;
            battleParty[currPlayer].state = 2;
            currPlayer += 1;
            substate = GAMESTATE_BATTLE_GET_NEXT_PLAYER;
        }
        else if (fire1pressed)
        {
            scrSfx(soundMenuSubExit, 50);
            o12_Hand.visible = false;
            
            if (prevSubstate == GAMESTATE_BATTLE_PLAYER_SELECT_ITEM)
            {
                substate = prevSubstate;
                sel = prevSel;
            }
            else
            {
                substate = 0;
                sel = origSel;
            }
        }
    }
    else if (substate == GAMESTATE_BATTLE_FIND_NEXT_ACTOR)
    {
        scr12_BattleMoveNext();
    }
    else if (substate == GAMESTATE_BATTLE_REFLEX_GAME)
    {
        scr12_BattleReflexGame();
    }
    else if (substate == GAMESTATE_BATTLE_VERIFY_TARGET_ENEMY)
    {
        if (miscCount > 0)
        {
            miscCount -= 1;
        }
        else
        {
            with (o12_skillMark)
                instance_destroy();
            
            miscCount = 0;
            miscCount2 = 0;
            enemy = enemies[battleParty[currPlayer].target];
            
            if (enemy == -4)
                enemy = instance_nearest(battleParty[currPlayer].x, battleParty[currPlayer].y, o12_battleEnemy);
            
            damageTotal = 0;
            substate = GAMESTATE_BATTLE_DAMAGE_TARGET_ENEMY;
        }
    }
    else if (substate == GAMESTATE_BATTLE_DAMAGE_TARGET_ENEMY)
    {
        scr12_BattlePartyDamage();
    }
    else if (substate == GAMESTATE_BATTLE_WAIT_FOR_TEXT_BOX_TO_DISAPPEAR)
    {
        if (!instance_exists(oTextBox) && !instance_exists(o12_BattleFX))
        {
            battleParty[currPlayer].state = 2;
            substate = GAMESTATE_BATTLE_FIND_NEXT_ACTOR;
        }
    }
    else if (substate == GAMESTATE_BATTLE_WAIT_FOR_MONSTERS_TO_DIE)
    {
        if (instance_exists(o12_FXdelay) || instance_exists(o12_BattleFX) || instance_exists(o12_battleDamage))
        {
        }
        else if (miscCount > 0)
        {
            miscCount -= 1;
        }
        else if (!instance_exists(oTextBox))
        {
            if (!instance_exists(o12_battleEnemy))
            {
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrString("battle_victory"), "", "");
                substate = GAMESTATE_BATTLE_VICTORY;
                
                with (o12_battleChar)
                {
                    walkAnimToggle = false;
                    alarm[0] = 20;
                }
                
                if (playBattleBGM)
                    scr12_BGM(true);
            }
            else
            {
                battleParty[currPlayer].state = 2;
                substate = GAMESTATE_BATTLE_FIND_NEXT_ACTOR;
            }
        }
    }
    else if (substate == 35)
    {
        for (i = currPlayer; i < numPlayers; i++)
        {
            if (party[i] != -4)
            {
                if (battleParty[i].run && party[i].hp > 0 && !battleParty[i].stunned)
                {
                    player = party[i];
                    playersAlive = numPlayers;
                    
                    for (j = 0; j < numPlayers; j++)
                    {
                        if (party[j].hp < 1)
                            playersAlive -= 1;
                    }
                    
                    n = rand(0, 7);
                    m = 0;
                    
                    while (m < 8)
                    {
                        if (enemies[n] != -4)
                        {
                            enemy = enemies[n];
                            var _playerTotalSpeed = player.spd + ceil(battleParty[i].runAttempts * (player.spd / 2)) + ceil((4 - playersAlive) * (player.spd / 2)) + scr12_ItemStatBonus(i, ITEM_STAT_SHOES);
                            
                            if (!battleCanRun)
                            {
                                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_flee_attempt", player.name), scrString("battle_flee_impossible"), "");
                                currPlayer = i;
                                substate = 36;
                                exit;
                            }
                            else if ((battleParty[i].blind || battleParty[i].confused) && _playerTotalSpeed < ceil(enemy.spd * 2))
                            {
                                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_flee_attempt", player.name), scrString("battle_flee_cant"), "");
                                currPlayer = i;
                                substate = 36;
                                exit;
                            }
                            else if (_playerTotalSpeed > enemy.spd || enemy.stunned)
                            {
                                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_flee_attempt", player.name), scrString("battle_flee_escape"), "");
                                fleeing = true;
                                currPlayer = i;
                                substate = GAMESTATE_BATTLE_VICTORY_RETURN_TO_MAP;
                                exit;
                            }
                            else
                            {
                                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_flee_attempt", player.name), scrStringVal("battle_flee_blocked", scr12_EnemyGetName(enemy.name)), "");
                                battleParty[i].runAttempts += 1;
                                currPlayer = i;
                                substate = 36;
                                exit;
                            }
                        }
                        
                        n++;
                        
                        if (n > 7)
                            n = 0;
                        
                        m++;
                        
                        if (m > 7)
                            break;
                    }
                }
            }
        }
        
        scr12_BattleEndOfTurnCleanUp();
        died = 0;
        
        for (i = 0; i < numPlayers; i++)
        {
            if (party[i].hp < 1)
            {
                died += 1;
                
                with (battleParty[i])
                {
                    x = origX;
                    speed = 0;
                    state = 0;
                }
                
                party[i].poisoned = false;
                battleParty[i].poisoned = false;
                battleParty[i].stunned = false;
                party[i].atk = party[i].atkMax;
                party[i].def = party[i].defMax;
                party[i].spd = party[i].spdMax;
                party[i].evd = party[i].evdMax;
            }
        }
        
        if (died == 4)
        {
            substate = GAMESTATE_BATTLE_GAMEOVER;
        }
        else
        {
            currPlayer = 0;
            substate = GAMESTATE_BATTLE_START_NEXT_ROUND_PAUSE;
        }
    }
    else if (substate == 36)
    {
        if (!instance_exists(oTextBox))
        {
            currPlayer += 1;
            substate = 35;
        }
    }
    else if (substate == 4)
    {
        tx = viewx + 64;
        ty = viewy + 8 + (40 * target);
        
        if (miscCount > 0)
        {
            miscCount -= 1;
        }
        else if (!instance_exists(oTextBox) && !instance_exists(o12_BattleFX) && !instance_exists(o12_battleDamage))
        {
            died = 0;
            
            for (i = 0; i < numPlayers; i++)
            {
                if (party[i].hp < 1)
                {
                    died += 1;
                    
                    with (battleParty[i])
                    {
                        x = origX;
                        speed = 0;
                        state = 0;
                    }
                    
                    party[i].poisoned = false;
                    battleParty[i].poisoned = false;
                    battleParty[i].stunned = false;
                }
            }
            
            if (died == numPlayers)
                substate = GAMESTATE_BATTLE_GAMEOVER;
            else
                substate = GAMESTATE_BATTLE_FIND_NEXT_ACTOR;
        }
    }
    else if (substate == GAMESTATE_BATTLE_PLAYER_SELECT_SKILL || substate == GAMESTATE_BATTLE_PLAYER_SKILL_SELECT_TARGET_PLAYER || substate == GAMESTATE_BATTLE_PLAYER_SKILL_SELECT_TARGET_ENEMY)
    {
        scr12_BattleSkillSetup();
    }
    else if (substate == GAMESTATE_BATTLE_PLAYER_USE_SKILL)
    {
        if (battleParty[currPlayer].state == 11)
        {
            scr12_BattlePartyUseSkill();
            player.moved = true;
            substate = GAMESTATE_BATTLE_WAIT_FOR_TEXT_BOX_TO_DISAPPEAR;
            scr12_BattleEnemiesDied();
        }
    }
    else if (substate == GAMESTATE_BATTLE_PLAYER_SELECT_ITEM || substate == GAMESTATE_BATTLE_PLAYER_ITEM_SELECT_TARGET_PLAYER || substate == GAMESTATE_BATTLE_PLAYER_USE_ITEM)
    {
        scr12_BattleItems();
    }
    else if (substate == GAMESTATE_BATTLE_GET_NEXT_PLAYER)
    {
        if (oGame.sprite_index != -1)
            exit;
        
        for (i = currPlayer; i < numPlayers; i++)
        {
            if (party[i].hp < 1)
            {
                currPlayer += 1;
                continue;
            }
            else if (battleParty[i].stunned)
            {
                currPlayer += 1;
                continue;
            }
            
            battleParty[currPlayer].state = 1;
            substate = GAMESTATE_BATTLE_SELECT_ACTION;
            sel = 0;
            exit;
        }
        
        if (currPlayer > (numPlayers - 1))
        {
            currPlayer = 0;
            substate = GAMESTATE_BATTLE_GET_NEXT_PLAYER_PAUSE;
            miscCount = 60;
        }
    }
    else if (substate == GAMESTATE_BATTLE_GET_NEXT_PLAYER_PAUSE)
    {
        if (miscCount > 0)
            miscCount -= 1;
        else
            substate = GAMESTATE_BATTLE_FIND_NEXT_ACTOR;
    }
    else if (substate == GAMESTATE_BATTLE_START_NEXT_ROUND_PAUSE)
    {
        if (miscCount > 0)
        {
            miscCount -= 1;
        }
        else
        {
            for (i = 0; i < numPlayers; i++)
            {
                if (party[i].hp > 0)
                {
                    if (battleParty[i].state == 0 && battleParty[i].shakeCount == 0)
                        substate = GAMESTATE_BATTLE_GET_NEXT_PLAYER;
                    
                    break;
                }
            }
        }
    }
}
