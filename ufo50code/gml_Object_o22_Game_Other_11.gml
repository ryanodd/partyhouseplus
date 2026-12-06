if (substate == 0)
{
    penalties[LT] = 0;
    penalties[RT] = 0;
    penaltyTimer = -1;
    penaltySide = NONE;
    points[LT] = 0;
    points[RT] = 0;
    winner = -1;
    rallyHits = 0;
    onServe = true;
    
    if (numPlayers == 1 || numPlayers == 4)
        lastScored = LT;
    else
        lastScored = scrChoose(LT, RT);
    
    if (global.g22_timeActive)
        matchTime = global.g22_timeLimit * 6000;
    else
        matchTime = -1;
    
    if (numPlayers == 2 || global.attractMode || endingMatch)
        currArena = rand(0, 5);
    else
        currArena = ds_list_find_value(arena, matchCount - 1);
    
    scr22_LoadArena(currArena);
    
    with (o22_PlayerL)
    {
        x = camera_get_view_x(view_get_camera(0)) + startX[team];
        y = camera_get_view_y(view_get_camera(0)) + startY;
        xstart = x;
        ystart = y;
        AIZone = 0;
        ai = false;
        aiLevel = 10;
        
        if (o22_Game.numPlayers == 4)
        {
            AIZone = -1;
            y = ystart - 32;
            var _LeftPartner = -4;
            
            if (!instance_exists(o22_PlayerL2))
                _LeftPartner = instance_create(x, ystart + 32, o22_PlayerL2);
            else
                _LeftPartner = instance_find(o22_PlayerL2, 0);
            
            with (_LeftPartner)
            {
                AIZone = 1;
                aiLevelStart = aiLevel;
                player = 1;
                y = other.ystart + 32;
            }
        }
    }
    
    with (o22_PlayerR)
    {
        x = camera_get_view_x(view_get_camera(0)) + startX[team];
        y = camera_get_view_y(view_get_camera(0)) + startY;
        var AICurve = [2, 4, 6, 7.5, 8.5];
        aiLevel = AICurve[clamp(o22_Game.matchCount - 1, 0, 4)];
        aiLevelStart = aiLevel;
        AIZone = 0;
        xstart = x;
        ystart = y;
        
        if (o22_Game.numPlayers == 2)
        {
            ai = false;
        }
        else if (o22_Game.numPlayers == 4)
        {
            AIZone = -1;
            y = ystart - 32;
            var _RightPartner = -4;
            
            if (!instance_exists(o22_PlayerR2))
                _RightPartner = instance_create(x, ystart + 32, o22_PlayerR2);
            else
                _RightPartner = instance_find(o22_PlayerR2, 0);
            
            with (_RightPartner)
            {
                AIZone = 1;
                aiLevel = AICurve[clamp(o22_Game.matchCount - 1, 0, 4)];
                aiLevelStart = aiLevel;
                y = other.ystart + 32;
            }
        }
    }
    
    if (numPlayers == 4)
    {
        scr22_CharacterTraits(p1_sel, o22_PlayerL);
        scr22_CharacterTraits(p2_sel, o22_PlayerL2);
        
        if ((c1_sel == -1 && c2_sel == -1) || (charsDefeated[c1_sel] && charsDefeated[c2_sel]))
        {
            c1_sel = -1;
            c2_sel = -1;
            var _f = 0;
            
            repeat (2)
            {
                var _list = ds_list_create();
                
                for (var _a = 0; _a < 6; _a++)
                {
                    if (!charsDefeated[_a] && _a != p1_sel && _a != p2_sel && _a != c1_sel && _a != c2_sel)
                        ds_list_add(_list, _a);
                }
                
                scrShuffle(_list);
                var _sel = ds_list_find_value(_list, scrIRandomRange(0, ds_list_size(_list) - 1));
                
                if (_f == 0)
                    c1_sel = _sel;
                else
                    c2_sel = _sel;
                
                ds_list_destroy(_list);
                _list = -1;
                _f++;
            }
            
            scr22_CharacterTraits(c1_sel, o22_PlayerR);
            scr22_CharacterTraits(c2_sel, o22_PlayerR2);
        }
    }
    else
    {
        scr22_CharacterTraits(p1_sel, o22_PlayerL);
        scr22_CharacterTraits(p2_sel, o22_PlayerR);
    }
    
    with (o22__Player)
    {
        ammo = 0;
        ammoRechargeCount = 0;
        stunCount = 0;
        sprite_index = sprStand;
        scr22_SwitchState(STATE_INACTIVE);
    }
    
    with (o22_Ref)
        scr22_SwitchState(STATE_WATCH_RALLY);
    
    with (o22_Ball)
        scr22_SwitchState(STATE_INACTIVE);
    
    if (global.attractMode || endingMatch)
    {
        with (o22_PlayerL)
        {
            ai = true;
            aiLevel = 10;
            aiLevelStart = aiLevel;
        }
        
        with (o22_PlayerR)
        {
            ai = true;
            aiLevel = 10;
            aiLevelStart = aiLevel;
        }
    }
    
    scr22_SwitchSub(1);
}
else if (substate == 1)
{
    if (miscCount++ >= 30)
        scr22_SwitchState(STATE_MATCH_INTRO);
}
