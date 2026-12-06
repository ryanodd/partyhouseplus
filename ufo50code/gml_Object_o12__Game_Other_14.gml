if (substate == 12 || substate == 22 || substate == 32 || substate == 51)
{
    if (prevHandBlinkToggleTimer > 0)
    {
        prevHandBlinkToggleTimer -= 1;
    }
    else
    {
        prevHandBlinkToggle = !prevHandBlinkToggle;
        
        if (!prevHandBlinkToggle)
            prevHandBlinkToggleTimer = ceil(prevHandBlinkToggleTimerMax / 3);
        else
            prevHandBlinkToggleTimer = prevHandBlinkToggleTimerMax;
    }
}
else
{
    prevHandBlinkToggle = true;
    prevHandBlinkToggleTimer = prevHandBlinkToggleTimerMax;
}

scrGetInput(0);

if (substate == GAMESTATE_MENU_SELECT_OPTION)
{
    n = 4;
    
    if (room == rm12_CowboysMap)
    {
        if (o12__Game.story >= 22 || rideHorse > 0)
            n = 5;
    }
    
    scr12_MenuMoveCheck(n, true);
    
    if (fire2pressed)
    {
        if (sel == 0)
        {
            scrSfx(soundMenuSubEnter, 50);
            sel = 0;
            invPage = 0;
            substate = GAMESTATE_MENU_ITEM_USE_OR_DROP;
        }
        else if (sel == 1)
        {
            scrSfx(soundMenuSubEnter, 50);
            sel = 0;
            substate = 2;
        }
        else if (sel == 2)
        {
            scrSfx(soundMenuSubEnter, 50);
            sel = 0;
            invPage = 0;
            substate = GAMESTATE_MENU_EQUIP_SELECT_CHAR;
            
            for (i = 0; i < invMax; i++)
            {
                scr12_ItemCheckType(inv[i]);
                
                if (!isWeapon && !isNecklace && !isArmor && !isShoes)
                    invEquip[i] = false;
                else
                    invEquip[i] = true;
            }
        }
        else if (sel == 3)
        {
            scrSfx(soundMenuSubEnter, 50);
            sel = 0;
            substate = GAMESTATE_MENU_STATS_SELECT_CHAR;
        }
        else if (sel == 4)
        {
            scrSfx(soundMenuSubEnter, 50);
            sel = 0;
            substate = 5;
        }
        else if (sel == 5)
        {
            if (scr12_RidingHorses(false))
            {
                var _canDismount = true;
                
                for (i = 0; i < numPlayers; i++)
                {
                    if (position_meeting(party[i].x, party[i].y, obj_floor))
                    {
                        _canDismount = false;
                        break;
                    }
                }
                
                if (_canDismount)
                {
                    with (o12_Player)
                    {
                        if (type > 8)
                            type = origType;
                        
                        var _tileCheck = scr12_TileCheck(x + 8, y + 8);
                        
                        if (_tileCheck == "BRUSH" || _tileCheck == "SWAMP")
                            drawHalf = true;
                        else
                            drawHalf = false;
                    }
                    
                    if (rideHorse == HORSE_RENTED_RIDING)
                    {
                        rideHorse = HORSE_RENTED;
                        rideHorseToggle = false;
                    }
                    
                    scr12_BGM(true);
                    scrDrawTextBoxSplit(scrString("mount_dismount"));
                }
                else
                {
                    scrDrawTextBoxSplit(scrString("mount_dismount_cant"));
                }
            }
            else
            {
                drawHalf = false;
                
                if (story >= 22)
                {
                    with (o12_mapEnemy)
                        instance_destroy();
                    
                    for (i = 0; i < numPlayers; i++)
                    {
                        obj = party[i];
                        obj.origType = obj.type;
                        obj.type = 10 + i;
                    }
                    
                    rideHorse = HORSE_NOT_RENTED;
                }
                else
                {
                    rideHorse = HORSE_RENTED_RIDING;
                }
                
                scr12_BGM(true);
                scrDrawTextBoxSplit(scrString("mount_up"));
            }
            
            state = 0;
            substate = 0;
            sel = 0;
            invPage = 0;
            skipFrame = true;
            exit;
        }
    }
    else if (fire1pressed)
    {
        scr12_MenuBack(0, 0, true);
        state = 0;
        
        with (o12_Player)
            canCheck = false;
        
        exit;
    }
}
else if (substate == GAMESTATE_MENU_ITEM_USE_OR_DROP)
{
    scr12_MenuMoveCheck(2, false);
    
    if (fire2pressed)
    {
        if (sel == 2)
        {
            scrSfx(soundMenuSort, 60, false, false);
            scr12_InvSort();
        }
        else
        {
            scrSfx(soundMenuSubEnter, 50);
            miscCount = sel;
            sel = 0;
            invPage = 0;
            substate = GAMESTATE_MENU_ITEM_SELECT;
        }
    }
    else if (fire1pressed)
    {
        scr12_MenuBack(0, 0, true);
    }
}
else if (substate == GAMESTATE_MENU_ITEM_SELECT)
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
        else if (miscCount == 1)
        {
            currItem = inv[sel + (10 * invPage)];
            var _itemType = scr12_ItemCheckType(currItem);
            
            if (_itemType == "ITEM_PLOT")
            {
                scrSfx(soundMenuNope, 50);
                substate = 14;
                scrDrawTextBoxOpenedSplit(scrString("use_item_plot"));
                
                with (oTextBox)
                    height = 48;
            }
            else if (currItem != "")
            {
                scrSfx(soundMenuSubSelect, 50);
                substate = 13;
                scrDrawTextBoxOpenedSplit(scrString("use_item_drop_check"));
                scr12_SetTextBoxYesNo(id, true);
                yesNo = -1;
            }
        }
        else
        {
            currItem = inv[sel + (10 * invPage)];
            var _itemType = scr12_ItemCheckType(currItem);
            
            if (_itemType == "ITEM_HEAL" || _itemType == "ITEM_UPGRADE")
            {
                scrSfx(soundMenuSubSelect, 50);
                prevSel = sel;
                sel = 0;
                substate = GAMESTATE_MENU_ITEM_SELECT_TARGET;
            }
            else if (_itemType == "ITEM_SLEEP")
            {
                if (room != rm12_CowboysMap)
                {
                    scrSfx(soundMenuNope, 50);
                    scrDrawTextBoxOpenedSplit(scrString("use_item_cant"));
                    
                    with (oTextBox)
                    {
                        currStr = 4;
                        height = 48;
                    }
                    
                    substate = GAMESTATE_MENU_ITEM_WAIT_FOR_TEXTBOX;
                }
                else
                {
                    scrSfx(soundMenuSubSelect, 50);
                    prevSel = sel;
                    sel = 0;
                    scrDrawTextBoxOpenedSplit(scrStringVal("use_item_check", currItem));
                    scr12_SetTextBoxYesNo(id, true);
                    yesNo = -1;
                    substate = GAMESTATE_MENU_ITEM_USE_BEDROLLS_CONFIRMATION;
                }
            }
            else if (_itemType == "ITEM_PLOT" || currItem == "LASSO")
            {
                scrSfx(soundMenuNope, 50);
                scrDrawTextBoxOpenedSplit(scrString("use_item_cant"));
                
                with (oTextBox)
                {
                    currStr = 4;
                    height = 48;
                }
                
                substate = GAMESTATE_MENU_ITEM_WAIT_FOR_TEXTBOX;
            }
            else if (currItem == "SALT")
            {
                scrSfx(soundCamo, 60);
                scrDrawTextBoxOpenedSplit(scrString("use_item_salt"));
                
                with (oTextBox)
                    height = 48;
                
                inv[sel + (10 * invPage)] = "";
                camoCount = camoCountMax;
                substate = GAMESTATE_MENU_ITEM_WAIT_FOR_TEXTBOX;
            }
            else if (currItem == "FEATHER")
            {
                scrSfx(soundMenuSubSelect, 50);
                prevSel = sel;
                sel = 0;
                scrDrawTextBoxOpenedSplit(scrStringVal("use_item_check", currItem));
                scr12_SetTextBoxYesNo(id, true);
                yesNo = -1;
                substate = GAMESTATE_MENU_ITEM_USE_FEATHER_CONFIRMATION;
            }
            else if (currItem != "")
            {
                scrSfx(soundMenuNope, 50);
                scrDrawTextBoxOpenedSplit(scrString("use_item_must_be_equip"));
                
                with (oTextBox)
                {
                    currStr = 4;
                    height = 48;
                }
                
                substate = GAMESTATE_MENU_ITEM_WAIT_FOR_TEXTBOX;
            }
        }
    }
    else if (fire1pressed)
    {
        scr12_MenuBack(miscCount, 1, true);
    }
}
else if (substate == GAMESTATE_MENU_ITEM_SELECT_TARGET)
{
    scr12_MenuMoveCheck(numPlayers - 1, true);
    
    if (fire2pressed)
    {
        substate = 11;
        var _player = party[sel];
        
        if (currItem == "BANDAGE" || currItem == "HERB" || currItem == "OINTMENT" || currItem == "MEDKIT" || currItem == "BANDHALF" || currItem == "HERBHALF" || currItem == "OINTHALF" || currItem == "MEDHALF")
        {
            if (_player.hp > 0 && _player.hp < _player.hpMax)
            {
                scrSfx(soundHeal, 60);
                
                if (currItem == "OINTMENT")
                    n = rand(40, 60);
                else if (currItem == "OINTHALF")
                    n = rand(40, 60);
                else if (currItem == "MEDKIT")
                    n = rand(100, 200);
                else if (currItem == "MEDHALF")
                    n = rand(100, 200);
                else
                    n = rand(10, 20);
                
                doc = 0;
                
                for (i = 0; i < numPlayers; i++)
                {
                    if (party[i].hp > 0 && party[i].perkDOC > doc)
                        doc = party[i].perkDOC;
                }
                
                n += (doc * n);
                _player.hp += n;
                _player.hp = min(_player.hp, _player.hpMax);
                
                if (currItem == "MEDKIT" && doc > 2)
                {
                    inv[prevSel + (10 * invPage)] = "MEDHALF";
                }
                else if (currItem == "MEDHALF" && doc > 2)
                {
                    inv[prevSel + (10 * invPage)] = "OINTMENT";
                }
                else if (currItem == "OINTMENT" && doc > 1)
                {
                    inv[prevSel + (10 * invPage)] = "OINTHALF";
                }
                else if ((currItem == "BANDAGE" || currItem == "HERB") && doc > 0)
                {
                    if (currItem == "BANDAGE")
                        inv[prevSel + (10 * invPage)] = "BANDHALF";
                    else if (currItem == "HERB")
                        inv[prevSel + (10 * invPage)] = "HERBHALF";
                }
                else
                {
                    inv[prevSel + (10 * invPage)] = "";
                }
            }
            else
            {
                scrSfx(soundMenuNope, 50);
            }
        }
        else if (currItem == "ROOTBEER" || currItem == "COFFEE" || currItem == "MINTLEAF" || currItem == "P.PEAR")
        {
            if (_player.sp < _player.spMax)
            {
                scrSfx(soundSPRestore, 60);
                var _spRestore;
                
                if (currItem == "COFFEE")
                    _spRestore = 999;
                else
                    _spRestore = rand(20, 30);
                
                _player.sp += _spRestore;
                _player.sp = min(_player.sp, _player.spMax);
                inv[prevSel + (10 * invPage)] = "";
            }
            else
            {
                scrSfx(soundMenuNope, 50);
            }
        }
        else if (currItem == "HOLYWATER")
        {
            if (_player.hp < 1)
            {
                scrSfx(soundRevive, 60);
                doc = 0;
                
                for (i = 0; i < numPlayers; i++)
                {
                    if (party[i].hp > 0 && party[i].perkDOC > doc)
                        doc = party[i].perkDOC;
                }
                
                if (doc < 1)
                    _player.hp = 1;
                else if (doc > 0)
                    _player.hp = doc * ceil(_player.hpMax / 8);
                else
                    _player.hp = 1;
                
                inv[prevSel + (10 * invPage)] = "";
                scr12_SortPartyByAlive();
            }
            else
            {
                scrSfx(soundMenuNope, 50);
            }
        }
        else if (currItem == "ANTIDOTE" || currItem == "ANTIHALF")
        {
            if (_player.poisoned)
            {
                scrSfx(soundHeal, 60);
                doc = 0;
                
                for (i = 0; i < numPlayers; i++)
                {
                    if (party[i].hp > 0 && party[i].perkDOC > doc)
                        doc = party[i].perkDOC;
                }
                
                _player.poisoned = false;
                
                if (doc > 1 && currItem == "ANTIDOTE")
                    inv[prevSel + (10 * invPage)] = "ANTIHALF";
                else
                    inv[prevSel + (10 * invPage)] = "";
            }
            else
            {
                scrSfx(soundMenuNope, 50);
            }
        }
        else if (currItem == "DOGTREAT A" || currItem == "DOGTREAT D" || currItem == "DOGTREAT E")
        {
            if (_player.type == PTYPE_DOG)
            {
                scrSfx(soundStatUpgrade, 60);
                
                if (currItem == "DOGTREAT A")
                {
                    n = rand(10, 20);
                    m = rand(8, 12);
                    
                    if ((_player.hpMax + n) > 999)
                        n = 999 - _player.hpMax;
                    
                    if ((_player.atkMax + m) > 999)
                        m = 999 - _player.atkMax;
                    
                    scrDrawTextBoxOpenedSplit(scrStringVal("use_item_dogtreat_a", _player.name, n, m));
                    _player.hpMax += n;
                    _player.hp += n;
                    _player.atkMax += m;
                    _player.atk += m;
                }
                else if (currItem == "DOGTREAT D")
                {
                    n = rand(10, 20);
                    m = rand(4, 6);
                    
                    if ((_player.hpMax + n) > 999)
                        n = 999 - _player.hpMax;
                    
                    if ((_player.defMax + m) > 999)
                        m = 999 - _player.defMax;
                    
                    scrDrawTextBoxOpenedSplit(scrStringVal("use_item_dogtreat_d", _player.name, n, m));
                    _player.hpMax += n;
                    _player.hp += n;
                    _player.defMax += m;
                    _player.def += m;
                }
                else if (currItem == "DOGTREAT E")
                {
                    n = rand(10, 20);
                    m = rand(2, 4);
                    
                    if ((_player.hpMax + n) > 999)
                        n = 999 - _player.hpMax;
                    
                    if ((_player.evdMax + m) > 60)
                        m = 60 - _player.evdMax;
                    
                    scrDrawTextBoxOpenedSplit(scrStringVal("use_item_dogtreat_e", _player.name, n, m));
                    _player.hpMax += n;
                    _player.hp += n;
                    _player.evdMax += m;
                    _player.evd += m;
                }
                
                with (oTextBox)
                    height = 48;
                
                inv[prevSel + (10 * invPage)] = "";
            }
            else
            {
                scrSfx(soundMenuNope, 50);
                scrDrawTextBoxOpenedSplit(scrStringVal("use_item_dogtreat_cant", _player.name));
                
                with (oTextBox)
                    height = 48;
            }
            
            substate = 14;
        }
        else if (currItem == "k MINE")
        {
            if (_player.type == PTYPE_SHAMAN || _player.type == PTYPE_MONK || _player.type == PTYPE_DOG)
            {
                scrSfx(soundMenuNope, 50);
                scrDrawTextBoxOpenedSplit(scrStringVal("use_item_mine_cant", _player.name));
                
                with (oTextBox)
                    height = 48;
            }
            else if (_player.spMax < scr12_SkillGetCost("MINE"))
            {
                scrSfx(soundMenuNope, 50);
                scrDrawTextBoxOpenedSplit(scrStringVal("use_item_mine_noskill", _player.name));
                
                with (oTextBox)
                    height = 48;
            }
            else if (scr12_SkillAdd("MINE", sel, true))
            {
                scrDrawTextBoxOpenedSplit(scrStringVal("use_item_mine", _player.name));
                
                with (oTextBox)
                    height = 48;
                
                inv[prevSel + (10 * invPage)] = "";
            }
            else
            {
                scrSfx(soundMenuNope, 50);
                scrDrawTextBoxOpenedSplit(scrStringVal("use_item_mine_cant", _player.name));
                
                with (oTextBox)
                    height = 48;
            }
            
            substate = 14;
        }
        else if (currItem == "k FOCUS")
        {
            if (_player.type == PTYPE_SHAMAN || _player.type == PTYPE_MONK || _player.type == PTYPE_DOG)
            {
                scrSfx(soundMenuNope, 50);
                scrDrawTextBoxOpenedSplit(scrStringVal("use_item_focus_cant", _player.name));
                
                with (oTextBox)
                    height = 48;
            }
            else if (_player.spMax < scr12_SkillGetCost("FOCUS"))
            {
                scrSfx(soundMenuNope, 50);
                scrDrawTextBoxOpenedSplit(scrStringVal("use_item_focus_noskill", _player.name));
                
                with (oTextBox)
                    height = 48;
            }
            else if (scr12_SkillAdd("FOCUS", sel, true))
            {
                scrDrawTextBoxOpenedSplit(scrStringVal("use_item_focus", _player.name));
                
                with (oTextBox)
                    height = 48;
                
                inv[prevSel + (10 * invPage)] = "";
            }
            else
            {
                scrSfx(soundMenuNope, 50);
                scrDrawTextBoxOpenedSplit(scrStringVal("use_item_focus_cant", _player.name));
                
                with (oTextBox)
                    height = 48;
            }
            
            substate = GAMESTATE_MENU_ITEM_WAIT_FOR_TEXTBOX;
        }
        
        sel = prevSel;
    }
    else if (fire1pressed)
    {
        scr12_MenuBack(prevSel, 11, true);
    }
}
else if (substate == GAMESTATE_MENU_ITEM_DROP_CONFIRMATION)
{
    if (yesNoWaiting && yesNo != -1)
    {
        if (yesNo == 0)
        {
            scrSfx(soundItemDrop, 60);
            inv[sel + (10 * invPage)] = "";
        }
        
        yesNoWaiting = false;
        yesNo = -1;
        substate = GAMESTATE_MENU_ITEM_SELECT;
        skipFrame = true;
    }
}
else if (substate == GAMESTATE_MENU_ITEM_WAIT_FOR_TEXTBOX)
{
    if (!instance_exists(oTextBox))
    {
        substate = GAMESTATE_MENU_ITEM_SELECT;
        skipFrame = true;
    }
}
else if (substate == GAMESTATE_MENU_ITEM_USE_BEDROLLS_CONFIRMATION)
{
    if (yesNoWaiting && yesNo != -1)
    {
        if (yesNo == OPTION_YES)
        {
            currItem = inv[sel + (10 * invPage)];
            
            for (i = 0; i < numPlayers; i++)
            {
                if (party[i].type > 8)
                    party[i].type = party[i].origType;
                
                if (party[i].hp > 0)
                {
                    party[i].hp += rand(80, 200);
                    
                    if (party[i].hp > party[i].hpMax)
                        party[i].hp = party[i].hpMax;
                    
                    party[i].sp += rand(10, 30);
                    
                    if (party[i].sp > party[i].spMax)
                        party[i].sp = party[i].spMax;
                }
            }
            
            inv[prevSel + (10 * invPage)] = "";
            scrDrawTextBoxSplit(scrString("use_item_bedrolls"));
            
            with (oTextBox)
                height = 48;
            
            with (o12_mapEnemy)
                instance_destroy();
            
            substate = GAMESTATE_MENU_ITEM_USE_BEDROLLS;
        }
        else
        {
            sel = prevSel;
            substate = GAMESTATE_MENU_ITEM_SELECT;
        }
        
        yesNoWaiting = false;
        yesNo = -1;
        skipFrame = true;
    }
}
else if (substate == GAMESTATE_MENU_ITEM_USE_BEDROLLS)
{
    if (!instance_exists(oTextBox))
    {
        scr12_MuteBGM();
        scrSfx(soundSleep, 80);
        oGame.fadeOut = true;
        state = GAMESTATE_CAMP_SLEEP;
    }
}
else if (substate == GAMESTATE_MENU_ITEM_USE_FEATHER_CONFIRMATION)
{
    if (yesNoWaiting && yesNo != -1)
    {
        if (yesNo == OPTION_YES)
        {
            inv[prevSel + (10 * invPage)] = "";
            scrDrawTextBoxSplit(scrString("use_item_feather"));
            
            with (oTextBox)
                height = 48;
            
            substate = GAMESTATE_MENU_ITEM_USE_FEATHER_1;
        }
        else
        {
            sel = prevSel;
            substate = GAMESTATE_MENU_ITEM_SELECT;
        }
        
        yesNoWaiting = false;
        yesNo = -1;
        skipFrame = true;
    }
}
else if (substate == GAMESTATE_MENU_ITEM_USE_FEATHER_1)
{
    if (!instance_exists(oTextBox))
    {
        oGame.fadeStyle = 1;
        oGame.fadeOut = true;
        substate = GAMESTATE_MENU_ITEM_USE_FEATHER_2;
        
        with (o12_Player)
        {
            if (type > 8)
                type = origType;
        }
        
        if (loadGame)
        {
            loadGame = false;
        }
        else
        {
            scr12_MuteBGM();
            scrSfx(soundWarp, 80);
            rideHorse = HORSE_NOT_RENTED;
        }
    }
}
else if (substate == GAMESTATE_MENU_ITEM_USE_FEATHER_2)
{
    if (oGame.fadeIn)
    {
        state = GAMESTATE_MAP;
        substate = -99;
        sel = 0;
        currPlayer = 0;
        miscCount = 0;
        miscCount2 = 0;
        battleType = 0;
        allDead = true;
        feather = true;
    }
}
else if (substate == GAMESTATE_MENU_SKILL_SELECT_CHAR)
{
    scr12_MenuMoveCheck(numPlayers - 1, true);
    
    if (fire2pressed)
    {
        var _player = party[sel];
        
        if (!instance_exists(_player))
        {
            scrSfx(soundMenuNope, 50);
        }
        else if (_player.hp > 0)
        {
            scrSfx(soundMenuSubEnter, 50);
            currPlayer = sel;
            sel = 0;
            substate = GAMESTATE_MENU_SKILL_SELECT_SKILL;
        }
        else
        {
            scrSfx(soundMenuNope, 50);
        }
    }
    else if (fire1pressed)
    {
        scr12_MenuBack(1, 0, true);
    }
}
else if (substate == GAMESTATE_MENU_SKILL_SELECT_SKILL)
{
    scr12_MenuMoveCheck(9, true);
    
    if (fire2pressed)
    {
        var _player = party[currPlayer];
        var _skill = _player.skills[sel];
        var _cost = scr12_SkillGetCost(_skill);
        
        if (_skill != "" && _player.sp >= _cost)
        {
            currSkill = _skill;
            
            if (currSkill == "CAMO")
            {
                scrSfx(soundCamo, 60);
                scrDrawTextBoxOpenedSplit(scrStringVal("use_skill_camo", _player.name));
                camoCount = camoCountMax + floor(camoCountMax * 0.25 * _player.perkSPIRIT);
                _player.sp -= _cost;
                prevSel = sel;
                substate = GAMESTATE_MENU_SKILL_WAIT_FOR_TEXTBOX;
            }
            else if (currSkill == "FORAGE")
            {
                scrSfx(soundForage, 60);
                var _forageSpot = instance_position(party[0].x, party[0].y, o12_mapForage);
                
                if (instance_exists(_forageSpot))
                {
                    n = rand(1, 10);
                    var _item = "HERB";
                    
                    if (area == AREA_SPIRITREALM)
                    {
                        if (n == 1)
                            _item = "P.PEAR";
                        else if (n == 2)
                            _item = "MINTLEAF";
                        else if (n == 3)
                            _item = "COFFEE";
                        else if (n == 4)
                            _item = "FEATHER";
                        else if (n == 5)
                            _item = "HOLYWATER";
                        else if (n == 6)
                            _item = "OINTMENT";
                        else if (n == 7)
                            _item = "SALT";
                        else if (n == 8)
                            _item = "ANTIDOTE";
                        else if (n == 9)
                            _item = "TOPAZ";
                    }
                    else if (_forageSpot.x == 1312 && _forageSpot.y == 992)
                    {
                        if (n == 1)
                            _item = "P.PEAR";
                        else if (n == 2)
                            _item = "P.PEAR";
                        else if (n == 3)
                            _item = "OINTMENT";
                        else if (n == 4)
                            _item = "OINTMENT";
                        else if (n == 5)
                            _item = "OINTMENT";
                        else if (n == 6)
                            _item = "OINTMENT";
                    }
                    else if (_forageSpot.x == 2000 && _forageSpot.y == 1920)
                    {
                        if (n == 1)
                            _item = "MINTLEAF";
                        else if (n == 2)
                            _item = "OINTMENT";
                        else if (n == 3)
                            _item = "OINTMENT";
                        else if (n == 4)
                            _item = "OINTMENT";
                    }
                    else if (n <= _forageSpot.rareItemChance)
                    {
                        _item = "MINTLEAF";
                    }
                    
                    if (!scr12_InvAdd(_item))
                        scrDrawTextBoxOpened(scrStringVal("use_skill_forage", _player.name), scr12_ItemGetName(_item), scrString("use_skill_inv_full"));
                    else
                        scrDrawTextBoxOpened(scrStringVal("use_skill_forage", _player.name), scr12_ItemGetName(_item), scrString("use_skill_forage_take"));
                }
                else
                {
                    scrDrawTextBoxOpenedSplit(scrStringVal("use_skill_forage_nothing", _player.name));
                }
                
                _player.sp -= _cost;
                prevSel = sel;
                substate = GAMESTATE_MENU_SKILL_WAIT_FOR_TEXTBOX;
            }
            else if (currSkill == "MINE")
            {
                scrSfx(soundMine, 60);
                var _forageSpot = instance_position(party[0].x, party[0].y, o12_mapMine);
                
                if (instance_exists(_forageSpot))
                {
                    n = rand(1, 20);
                    var _item = "IRON ORE";
                    
                    if (_forageSpot.rareItemChance > 1)
                    {
                        if (n == 1)
                            _item = "ABYSSIDIAN";
                        else if (n == 2)
                            _item = "DIAMOND";
                        else if (n == 3)
                            _item = "RUBY";
                        else if (n == 4)
                            _item = "EMERALD";
                        else if (n == 5)
                            _item = "TOPAZ";
                        else if (n < 8)
                            _item = "GOLD";
                        else if (n < 11)
                            _item = "SILVER";
                    }
                    else if (n == 1)
                    {
                        _item = "RUBY";
                    }
                    else if (n == 2)
                    {
                        _item = "EMERALD";
                    }
                    else if (n == 3)
                    {
                        _item = "TOPAZ";
                    }
                    else if (n < 6)
                    {
                        _item = "GOLD";
                    }
                    else if (n < 9)
                    {
                        _item = "SILVER";
                    }
                    
                    if (!scr12_InvAdd(_item))
                        scrDrawTextBoxOpened(scrStringVal("use_skill_mine", _player.name), scr12_ItemGetName(_item), scrString("use_skill_inv_full"));
                    else
                        scrDrawTextBoxOpened(scrStringVal("use_skill_mine", _player.name), scr12_ItemGetName(_item), scrString("use_skill_mine_take"));
                }
                else
                {
                    scrDrawTextBoxOpenedSplit(scrStringVal("use_skill_mine_nothing", _player.name));
                }
                
                _player.sp -= _cost;
                prevSel = sel;
                substate = GAMESTATE_MENU_SKILL_WAIT_FOR_TEXTBOX;
            }
            else if (currSkill == "HEAL" || currSkill == "HEAL2" || currSkill == "ANTI" || currSkill == "REVIVE")
            {
                scrSfx(soundMenuSubEnter, 50);
                prevSel = sel;
                sel = 0;
                substate = GAMESTATE_MENU_SKILL_SELECT_TARGET;
            }
            else
            {
                scrSfx(soundMenuNope, 50);
                scrDrawTextBoxOpenedSplit(scrString("use_skill_only_battle"));
                
                with (oTextBox)
                {
                    currStr = 4;
                    height = 48;
                }
                
                prevSel = sel;
                substate = GAMESTATE_MENU_SKILL_WAIT_FOR_TEXTBOX;
            }
        }
        else if (_player.sp < _cost)
        {
            scrSfx(soundMenuNope, 50);
            
            if (_skill == "CAMO" || _skill == "FORAGE" || _skill == "MINE" || _skill == "HEAL" || _skill == "HEAL2" || _skill == "ANTI" || _skill == "REVIVE")
                scrDrawTextBoxOpenedSplit(scrString("use_skill_no_sp"));
            else
                scrDrawTextBoxOpenedSplit(scrString("use_skill_only_battle"));
            
            with (oTextBox)
            {
                currStr = 4;
                height = 48;
            }
            
            prevSel = sel;
            substate = GAMESTATE_MENU_SKILL_WAIT_FOR_TEXTBOX;
        }
    }
    else if (fire1pressed)
    {
        scr12_MenuBack(currPlayer, GAMESTATE_MENU_SKILL_SELECT_CHAR, true);
    }
}
else if (substate == GAMESTATE_MENU_SKILL_SELECT_TARGET)
{
    scr12_MenuMoveCheck(numPlayers - 1, true);
    
    if (fire2pressed)
    {
        var _caster = party[currPlayer];
        var _target = party[sel];
        var _cost = scr12_SkillGetCost(currSkill);
        
        if (_caster.sp >= _cost)
        {
            var _skillSuccess = true;
            var _hpRestore = 0;
            
            if (currSkill == "HEAL" && _target.hp < _target.hpMax && _target.hp > 0)
            {
                scrSfx(soundHeal, 60);
                _hpRestore = scr12_SkillGetVal(_caster, _target, currSkill);
            }
            else if (currSkill == "HEAL2" && _target.hp < _target.hpMax && _target.hp > 0)
            {
                scrSfx(soundHeal, 60);
                _hpRestore = scr12_SkillGetVal(_caster, _target, currSkill);
            }
            else if (currSkill == "REVIVE" && _target.hp < 1)
            {
                scrSfx(soundRevive, 60);
                _hpRestore = scr12_SkillGetVal(_caster, _target, currSkill);
            }
            else if (currSkill == "ANTI" && _target.poisoned)
            {
                scrSfx(soundHeal, 60);
                _target.poisoned = false;
            }
            else
            {
                _skillSuccess = false;
            }
            
            if (_skillSuccess)
            {
                _caster.sp -= _cost;
                _target.hp += _hpRestore;
                _target.hp = min(_target.hp, _target.hpMax);
                scr12_SortPartyByAlive();
            }
            else
            {
                scrSfx(soundMenuNope, 50);
            }
        }
        
        sel = prevSel;
        substate = GAMESTATE_MENU_SKILL_SELECT_SKILL;
    }
    else if (fire1pressed)
    {
        scr12_MenuBack(prevSel, GAMESTATE_MENU_SKILL_SELECT_SKILL, true);
    }
}
else if (substate == GAMESTATE_MENU_SKILL_WAIT_FOR_TEXTBOX)
{
    if (!instance_exists(oTextBox))
    {
        sel = prevSel;
        substate = 21;
        skipFrame = true;
    }
}
else if (substate == GAMESTATE_MENU_EQUIP_SELECT_CHAR)
{
    scr12_MenuMoveCheck(numPlayers - 1, true);
    
    if (fire2pressed)
    {
        scrSfx(soundMenuSubEnter, 50);
        currPlayer = sel;
        sel = 0;
        substate = GAMESTATE_MENU_EQUIP_SELECT_ITEM;
    }
    else if (fire1pressed)
    {
        scr12_MenuBack(2, GAMESTATE_MENU_SELECT_OPTION, true);
    }
}
else if (substate == GAMESTATE_MENU_EQUIP_SELECT_ITEM)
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
        else
        {
            currItem = inv[sel + (10 * invPage)];
            prevSel = sel;
            var _canEquip = scr12_ItemCanEquip(party[currPlayer], currItem);
            
            if (currItem == "")
                _canEquip = true;
            
            if (_canEquip)
            {
                scrSfx(soundMenuSubSelect, 50);
                
                if (isNecklace)
                    sel = 2;
                else if (isArmor)
                    sel = 3;
                else if (isShoes)
                    sel = 4;
                else if (party[currPlayer].perkONEARM)
                    sel = 1;
                else if (party[currPlayer].perkDOG)
                    sel = 2;
                else
                    sel = 0;
                
                substate = GAMESTATE_MENU_EQUIP_SELECT_ITEM_SLOT;
            }
            else
            {
                scrSfx(soundMenuNope, 50);
                scrDrawTextBoxOpenedSplit(scrString("use_item_cant_equip"));
                
                with (oTextBox)
                {
                    currStr = 4;
                    height = 48;
                }
                
                substate = GAMESTATE_MENU_EQUIP_WAIT_FOR_TEXTBOX;
            }
        }
    }
    else if (fire1pressed)
    {
        scr12_MenuBack(currPlayer, GAMESTATE_MENU_EQUIP_SELECT_CHAR, true);
    }
}
else if (substate == GAMESTATE_MENU_EQUIP_SELECT_ITEM_SLOT)
{
    var _selPrev = sel;
    var _player = party[currPlayer];
    scr12_MenuMoveCheck(4, false, 0);
    var _iSel = prevSel + (10 * invPage);
    var _itemType = scr12_ItemCheckType(inv[_iSel]);
    
    if (isWeapon)
    {
        if (pressUp)
        {
            if (sel == 0)
            {
                if (_player.perkONEARM)
                    sel = 1;
            }
            else
            {
                sel = 0;
            }
        }
        else if (pressDown)
        {
            if (sel == 1)
            {
                if (!_player.perkDUALW)
                    sel = 0;
            }
            else
            {
                sel = 1;
            }
        }
    }
    else if (isNecklace)
    {
        sel = 2;
    }
    else if (isArmor)
    {
        sel = 3;
    }
    else if (isShoes)
    {
        sel = 4;
    }
    else if (pressUp)
    {
        if (sel == 0 && _player.perkONEARM)
            sel = 1;
        else if (sel == 1 && _player.perkONEARM)
            sel = 1;
        else if (sel == 1 && !_player.perkDUALW)
            sel = 0;
    }
    else if (pressDown)
    {
        if (sel == 1 && !_player.perkDUALW)
            sel = 2;
    }
    
    if (_player.perkDOG)
        sel = 2;
    
    if (sel != _selPrev)
        scrSfx(soundMenuNavi, 30);
    
    if (fire2pressed)
    {
        var _equipSuccess = false;
        
        if (inv[_iSel] == "")
        {
            scrSfx(soundUnequip, 60);
            
            if (sel == 0)
            {
                inv[_iSel] = _player.rightHand;
                _player.rightHand = currItem;
            }
            else if (sel == 1)
            {
                inv[_iSel] = _player.leftHand;
                _player.leftHand = currItem;
            }
            else if (sel == 2)
            {
                if (_player.neck == "f RESIST")
                    _player.res -= RESIST_NECKLACE_BONUS;
                else if (_player.neck == "f SHAMAN")
                    _player.spMax -= SHAMAN_NECKLACE_BONUS;
                
                inv[_iSel] = _player.neck;
                _player.neck = currItem;
            }
            else if (sel == 3)
            {
                inv[_iSel] = _player.body;
                _player.body = currItem;
            }
            else if (sel == 4)
            {
                inv[_iSel] = _player.feet;
                _player.feet = currItem;
            }
        }
        else if (_itemType == "PISTOL" && _player.perkPISTOL == 0)
        {
        }
        else if (_itemType == "SHOTGUN" && _player.perkSHOTGUN == 0)
        {
        }
        else if (_itemType == "RIFLE" && _player.perkRIFLE == 0)
        {
        }
        else if (_itemType == "HEAVY" && _player.perkHEAVY == 0)
        {
        }
        else if (_itemType == "BOW" && _player.perkONEARM > 0)
        {
        }
        else if (_itemType == "BOW" && sel == 1)
        {
        }
        else if (_itemType == "BOW" && sel == 0 && _player.leftHand != "")
        {
        }
        else if (sel == 1 && scr12_ItemCheckType(_player.rightHand, false) == "BOW")
        {
        }
        else if (sel == 0 && _player.leftHand != "" && !_player.perkDUALW)
        {
        }
        else if (sel == 1 && _player.rightHand != "" && !_player.perkDUALW)
        {
        }
        else if (sel == 0 && _player.perkONEARM == 1)
        {
        }
        else if (sel == 0 && _player.leftHand == "" && (_itemType == "SHOTGUN" || _itemType == "RIFLE") && _player.perkONEARM == 0)
        {
            _equipSuccess = true;
            inv[_iSel] = _player.rightHand;
            _player.rightHand = currItem;
        }
        else if (sel == 1 && _player.rightHand == "" && (_itemType == "SHOTGUN" || _itemType == "RIFLE") && _player.perkONEARM == 0)
        {
            _equipSuccess = true;
            inv[_iSel] = _player.leftHand;
            _player.rightHand = currItem;
        }
        else if (sel == 0 && isWeapon)
        {
            var _leftHandType = scr12_ItemCheckType(_player.leftHand);
            
            if (_leftHandType == "NONE" || _leftHandType == _itemType)
            {
                _equipSuccess = true;
                inv[_iSel] = _player.rightHand;
                invEquip[_iSel] = true;
                _player.rightHand = currItem;
            }
        }
        else if (sel == 1 && isWeapon)
        {
            var _rightHandType = scr12_ItemCheckType(_player.rightHand);
            
            if (_rightHandType == "NONE" || _rightHandType == _itemType)
            {
                _equipSuccess = true;
                inv[_iSel] = _player.leftHand;
                invEquip[_iSel] = true;
                _player.leftHand = currItem;
            }
        }
        else if (sel == 2 && isNecklace)
        {
            _equipSuccess = true;
            
            if (_player.neck == "f RESIST")
                _player.res -= RESIST_NECKLACE_BONUS;
            else if (_player.neck == "f SHAMAN")
                _player.spMax -= SHAMAN_NECKLACE_BONUS;
            
            if (inv[_iSel] == "f RESIST")
                _player.res += RESIST_NECKLACE_BONUS;
            else if (inv[_iSel] == "f SHAMAN")
                _player.spMax += SHAMAN_NECKLACE_BONUS;
            
            inv[_iSel] = _player.neck;
            _player.neck = currItem;
        }
        else if (sel == 3 && isArmor)
        {
            var _playerTypeTemp = _player.type;
            
            if (_playerTypeTemp > 8)
                _playerTypeTemp = _player.origType;
            
            if (scr12_ItemArmorCanWear(_playerTypeTemp, currItem))
            {
                _equipSuccess = true;
                inv[_iSel] = _player.body;
                _player.body = currItem;
            }
        }
        else if (sel == 4 && isShoes)
        {
            _equipSuccess = true;
            inv[_iSel] = _player.feet;
            _player.feet = currItem;
        }
        
        if (_equipSuccess)
        {
            scrSfx(soundEquip, 60);
            _player.hp = min(_player.hp, _player.hpMax);
            _player.sp = min(_player.sp, _player.spMax);
        }
        else
        {
            scrSfx(soundMenuNope, 50);
        }
        
        sel = prevSel;
        substate = GAMESTATE_MENU_EQUIP_SELECT_ITEM;
    }
    else if (fire1pressed)
    {
        scr12_MenuBack(prevSel, GAMESTATE_MENU_EQUIP_SELECT_ITEM, false);
    }
}
else if (substate == GAMESTATE_MENU_EQUIP_WAIT_FOR_TEXTBOX)
{
    if (!instance_exists(oTextBox))
        scr12_MenuBack(-1, GAMESTATE_MENU_EQUIP_SELECT_ITEM, false, false);
}
else if (substate == GAMESTATE_MENU_STATS_SELECT_CHAR)
{
    scr12_MenuMoveCheck(numPlayers - 1, true);
    
    if (fire2pressed)
    {
        scrSfx(soundMenuSubEnter, 50);
        currPlayer = sel;
        sel = 0;
        substate = 41;
    }
    else if (fire1pressed)
    {
        scr12_MenuBack(3, 0, true);
    }
}
else if (substate == 41)
{
    scr12_MenuMoveCheck(10, true);
    
    if (fire1pressed)
        scr12_MenuBack(currPlayer, 4, true);
}
else if (substate == 5)
{
    scr12_MenuMoveCheck(numPlayers - 1, true);
    
    if (fire2pressed)
    {
        scrSfx(soundMenuSubSelect, 50);
        currPlayer = sel;
        substate = 51;
    }
    else if (fire1pressed)
    {
        scr12_MenuBack(4, 0, true);
    }
}
else if (substate == 51)
{
    scr12_MenuMoveCheck(numPlayers - 1, true);
    
    if (fire2pressed)
    {
        var _switched = scr12_PartySwitch(currPlayer, sel);
        
        if (_switched)
            scrSfx(soundMenuSort, 60);
        else
            scrSfx(soundMenuSubExit, 50);
        
        substate = 5;
    }
    else if (fire1pressed)
    {
        scr12_MenuBack(currPlayer, 5, true);
    }
}
