function scr12_BattleSkillSetup()
{
    if (substate == GAMESTATE_BATTLE_PLAYER_SELECT_SKILL)
    {
        scr12_MenuMoveCheck(9, true);
        
        if (fire2pressed)
        {
            var _skill = party[currPlayer].skills[sel];
            
            if (_skill != "" && _skill != "FORAGE" && _skill != "MINE" && _skill != "CAMO" && party[currPlayer].sp >= scr12_SkillGetCost(_skill))
            {
                party[currPlayer].skill = _skill;
                
                switch (_skill)
                {
                    case "HEAL":
                    case "HEAL2":
                    case "FLAP":
                    case "HOWL":
                    case "SHIELD":
                    case "ANTI":
                    case "REVIVE":
                    case "HAWKEYE":
                        scrSfx(soundMenuSubSelect, 50);
                        party[currPlayer].skillType = SKILLTYPE_SINGLE_ALLY;
                        substate = GAMESTATE_BATTLE_PLAYER_SKILL_SELECT_TARGET_PLAYER;
                        break;
                    
                    case "GUST":
                    case "FLURRY":
                    case "GALLOP":
                    case "REGEN":
                    case "2STEP":
                    case "CHACHA":
                    case "WALTZ":
                    case "TANGO":
                    case "FOCUS":
                    case "MULTHIT":
                    case "BERSERK":
                    case "HARDEN":
                    case "PROTECT":
                    case "CONCEAL":
                        scrSfx(soundBattleActionSet, 60);
                        party[currPlayer].skillType = SKILLTYPE_NOT_SINGLE_ALLY;
                        battleParty[currPlayer].state = 2;
                        battleParty[currPlayer].useSkill = true;
                        o12_Hand.visible = false;
                        currPlayer++;
                        substate = GAMESTATE_BATTLE_GET_NEXT_PLAYER;
                        break;
                    
                    default:
                        scrSfx(soundMenuSubSelect, 50);
                        party[currPlayer].skillType = SKILLTYPE_NOT_SINGLE_ALLY;
                        
                        with (o12_Hand)
                        {
                            x = other.viewx;
                            y = other.viewy;
                            visible = true;
                            obj = instance_nearest(x, y, o12_battleEnemy);
                            x = obj.x - 16;
                            y = obj.y + (obj.sprite_height / 2);
                        }
                        
                        substate = GAMESTATE_BATTLE_PLAYER_SKILL_SELECT_TARGET_ENEMY;
                        break;
                }
                
                prevSel = sel;
                sel = 0;
            }
            else if (_skill != "")
            {
                scrSfx(soundMenuNope, 50);
            }
        }
        else if (fire1pressed)
        {
            scrSfx(soundMenuSubExit, 50);
            sel = origSel;
            substate = 0;
        }
    }
    else if (substate == GAMESTATE_BATTLE_PLAYER_SKILL_SELECT_TARGET_PLAYER)
    {
        scr12_MenuMoveCheck(3, false);
        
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
            o12_Hand.visible = false;
            battleParty[currPlayer].state = 2;
            battleParty[currPlayer].target = sel;
            battleParty[currPlayer].useSkill = true;
            currPlayer++;
            substate = GAMESTATE_BATTLE_GET_NEXT_PLAYER;
        }
        else if (fire1pressed)
        {
            scrSfx(soundMenuSubExit, 50);
            o12_Hand.visible = false;
            sel = prevSel;
            substate = GAMESTATE_BATTLE_PLAYER_SELECT_SKILL;
        }
    }
    else if (substate == GAMESTATE_BATTLE_PLAYER_SKILL_SELECT_TARGET_ENEMY)
    {
        if (instance_exists(o12_Hand))
        {
            o12_Hand.faceLeft = false;
            target = o12_Hand.target;
            var _xPrev = o12_Hand.x;
            var _yPrev = o12_Hand.y;
            
            if (pressLeft)
            {
                o12_Hand.x -= target.sprite_width / 2;
                
                for (i = 0; i < 3; i++)
                {
                    if (instance_position(o12_Hand.x, o12_Hand.y, o12_battleEnemy) != -4)
                        break;
                    else
                        o12_Hand.x -= target.sprite_width;
                }
                
                if (instance_position(o12_Hand.x, o12_Hand.y, o12_battleEnemy) == -4)
                {
                    if (o12_Hand.y < (camera_get_view_y(view_get_camera(0)) + 108))
                        o12_Hand.y += target.sprite_height;
                    else
                        o12_Hand.y -= target.sprite_height;
                }
            }
            else if (pressRight)
            {
                o12_Hand.x += target.sprite_width * 1.5;
                
                for (i = 0; i < 3; i++)
                {
                    if (instance_position(o12_Hand.x, o12_Hand.y, o12_battleEnemy) != -4)
                        break;
                    else
                        o12_Hand.x += target.sprite_width;
                }
                
                if (instance_position(o12_Hand.x, o12_Hand.y, o12_battleEnemy) == -4)
                {
                    if (o12_Hand.y < (camera_get_view_y(view_get_camera(0)) + 108))
                        o12_Hand.y += target.sprite_height;
                    else
                        o12_Hand.y -= target.sprite_height;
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
                obj = instance_place(x, y, o12_battleEnemy);
                
                if (!instance_exists(obj))
                    obj = instance_nearest(x, y, o12_battleEnemy);
                
                x = obj.x - 16;
                y = obj.y + (obj.sprite_height / 2);
                target = obj;
            }
            
            if (o12_Hand.x != _xPrev || o12_Hand.y != _yPrev)
                scrSfx(soundBattleTargetNavi, 30);
            
            if (fire2pressed)
            {
                scrSfx(soundBattleActionSet, 60);
                battleParty[currPlayer].target = o12_Hand.target;
                o12_Hand.visible = false;
                battleParty[currPlayer].state = 2;
                battleParty[currPlayer].useSkill = true;
                currPlayer++;
                substate = GAMESTATE_BATTLE_GET_NEXT_PLAYER;
            }
            else if (fire1pressed)
            {
                scrSfx(soundMenuSubExit, 50);
                o12_Hand.visible = false;
                sel = prevSel;
                substate = GAMESTATE_BATTLE_PLAYER_SELECT_SKILL;
            }
        }
    }
}
