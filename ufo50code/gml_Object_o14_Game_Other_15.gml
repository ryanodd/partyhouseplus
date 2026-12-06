if (substate == 0)
{
    substate = 1;
    tSpeak = 20;
    set_view(768, 224);
    sel = 3;
    subsel = 1;
    thugActionID = THUG_NOTHING;
    thugActionName = "";
    thugActionCost = 0;
    
    if (!thugActionTaken)
        scr14_MessageSet(scrString("thug_greeting"));
    else
        scr14_MessageSet(scrString("thug_already_hired"));
}

if (substate == 1)
{
    if (tSpeak != -1)
    {
        if (tSpeak-- <= 0)
        {
            scrSfx(sfx_speak01a, 70);
            tSpeak = -1;
        }
    }
    
    var pPos = sel + (subsel * 10);
    
    if (pressLeft)
        sel--;
    
    if (pressRight)
        sel++;
    
    if (sel < 0)
        sel = 3;
    
    if (sel > 3)
        sel = 0;
    
    if (pressUp)
        subsel--;
    
    if (pressDown)
        subsel++;
    
    if (subsel < 0)
        subsel = 1;
    
    if (subsel > 1)
        subsel = 0;
    
    if (sel == 3)
        subsel = 1;
    
    if (thugActionTaken)
    {
        sel = 3;
        subsel = 1;
    }
    
    if (pressLeft || pressRight || pressUp || pressDown)
    {
        if (subsel == 0)
        {
            if (sel == 0)
            {
                thugActionID = THUG_ROIDS;
                scr14_MessageSet(scrString("thug_steroids_1"));
            }
            
            if (sel == 1)
            {
                thugActionID = THUG_LITTER;
                scr14_MessageSet(scrString("thug_litter_1"));
            }
            
            if (sel == 2)
            {
                thugActionID = THUG_CRIPPLE;
                scr14_MessageSet(scrString("thug_cripple_1"));
            }
        }
        else if (subsel == 1)
        {
            if (sel == 0)
            {
                thugActionID = THUG_DRUGS;
                scr14_MessageSet(scrString("thug_drug_1"));
            }
            
            if (sel == 1)
            {
                thugActionID = THUG_POISON;
                
                if (poolIndex < (ds_list_size(generalPool) - 2))
                    scr14_MessageSet(scrString("thug_poison_1"));
                else
                    scr14_MessageSet(scrString("thug_poison_unavail_1"));
            }
            
            if (sel == 2)
            {
                thugActionID = THUG_GUARD;
                scr14_MessageSet(scrString("thug_guard_1"));
            }
            
            if (sel == 3)
            {
                thugActionID = THUG_NOTHING;
                scr14_MessageSet(scrString("thug_goodbye"));
            }
        }
        
        thugActionCost = COST[thugActionID];
        thugActionName = NAME[thugActionID];
    }
    
    if (pPos != (sel + (subsel * 10)))
    {
    }
    
    if (fire1pressed)
    {
        scrSfx(sfx_select08, 40);
        scr14_ChangeState(STATE_TURN_MAIN);
        exit;
    }
    
    if (fire2pressed)
    {
        if (sel != 3)
        {
            if (thugActionID == THUG_POISON && poolIndex >= (ds_list_size(generalPool) - 2))
            {
                scrSfx(soundInactive, 55);
                scr14_MessageSet(scrString("thug_poison_unavail_2"));
            }
            else if (scr14_GetCash(currPlayer) >= thugActionCost)
            {
                scrSfx(sfx_navi01, 30);
                
                if (thugActionID == THUG_ROIDS)
                    scrMessageSet(scrString("thug_steroids_2"));
                else if (thugActionID == THUG_LITTER)
                    scrMessageSet(scrString("thug_litter_2"));
                else if (thugActionID == THUG_CRIPPLE)
                    scrMessageSet(scrString("thug_cripple_2"));
                else if (thugActionID == THUG_DRUGS)
                    scrMessageSet(scrString("thug_drug_2"));
                else if (thugActionID == THUG_POISON)
                    scrMessageSet(scrString("thug_poison_2"));
                else if (thugActionID == THUG_GUARD)
                    scrMessageSet(scrString("thug_guard_2"));
                
                scrMessageInsertBreaks(256);
                substate = 2;
                subsel = 0;
            }
            else
            {
                scrSfx(soundInactive, 55);
                scr14_MessageSet(scrString("thug_low_cash"));
            }
        }
        else
        {
            scrSfx(sfx_select08, 40);
            scr14_ChangeState(STATE_TURN_MAIN);
            exit;
        }
    }
    
    if (!instance_exists(o14_Hand))
        exit;
    
    if (sel != 3)
    {
        o14_Hand.faceLeft = false;
        o14_Hand.x = 880 + (sel * 48);
        o14_Hand.y = 304 + (subsel * 48);
    }
    else
    {
        o14_Hand.faceLeft = false;
        o14_Hand.x = 1088;
        o14_Hand.y = 352;
    }
}
else if (substate == 2)
{
    var pPos = subsel;
    
    if (pressUp)
        subsel--;
    
    if (pressDown)
        subsel++;
    
    if (subsel < 0)
        subsel = 3;
    
    if (subsel > 3)
        subsel = 0;
    
    if (pPos != subsel)
        scrSfx(sfx_navi01, 25);
    
    if (fire2pressed)
    {
        if (subsel == 3)
        {
            scrSfx(sfx_deselect01, 30);
            sel = 3;
            subsel = 1;
            substate = 1;
            scr14_MessageSet(scrString("thug_cancel"));
        }
        else
        {
            scrSfx(sfx_speak01b, 71);
            thugActionTaken = true;
            scr14_ChangeCash(currPlayer, -thugActionCost);
            scr14_AddThugAction(currPlayer, thugActionID, subsel);
            sel = 3;
            subsel = 1;
            substate = 1;
            scr14_MessageSet(scrString("thug_finalize_purchase"));
        }
    }
    
    if (!instance_exists(o14_Hand))
        exit;
    
    o14_Hand.faceLeft = false;
    o14_Hand.x = 816;
    o14_Hand.y = 302 + (subsel * 16);
    
    if (subsel == 3)
        o14_Hand.y += 16;
}

if (thugActionTaken)
{
    with (o14_ThugButtons)
        visible = false;
}
else
{
    with (o14_ThugButtons)
        visible = true;
}
