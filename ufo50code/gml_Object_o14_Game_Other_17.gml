var numStable = 0;

for (var i = 0; i < 2; i++)
{
    if (stable[i] != -4)
        numStable++;
}

if (substate == 0)
{
    substate = 1;
    tSpeak = 20;
    set_view(1152, 224);
    sel = 3;
    subsel = 0;
    
    if (sponsorActionTaken)
        scr14_MessageSet(scrString("breeder_already_sponsored"));
    else if (numStable == 0)
        scr14_MessageSet(scrString("breeder_greeting_1"));
    else if (numStable < 3)
        scr14_MessageSet(scrString("breeder_greeting_2"));
    else
        scr14_MessageSet(scrString("breeder_no_room"));
}

if (substate == 1)
{
    if (tSpeak != -1)
    {
        if (tSpeak-- <= 0)
        {
            scrSfx(sfx_speak03a, 70);
            tSpeak = -1;
        }
    }
    
    var pPos = sel;
    
    do
    {
        if (pressLeft)
            sel--;
        
        if (pressRight)
            sel++;
        
        if (sel < 0)
            sel = 3;
        
        if (sel > 3)
            sel = 0;
    }
    until (sel == 3 || sponsee[sel] != -4);
    
    if (numStable == 3)
        sel = 3;
    
    if (sponsorActionTaken)
        sel = 3;
    
    if (pPos != sel)
    {
    }
    
    if (pressLeft || pressRight)
    {
        if (sel != 3)
        {
            var msg = scrStringVal("breeder_has_won", sponsee[sel].name, sponsee[sel].wins, sponsee[sel].races);
            scr14_MessageSet(msg);
        }
        else if (numStable == 3)
        {
            scr14_MessageSet(scrString("breeder_no_room"));
        }
        else if (!sponsorActionTaken)
        {
            scr14_MessageSet(scrString("breeder_goodbye"));
        }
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
            if (scr14_GetCash(currPlayer) >= sponseeCost[sel])
            {
                scrSfx(sfx_speak03b, 71);
                scr14_MessageSet(scrString("breeder_bye"));
                scr14_ChangeCash(currPlayer, -sponseeCost[sel]);
                sponsee[sel].sponsor = currPlayer;
                sponsee[sel] = -4;
                scr14_GetStable();
                sponsorActionTaken = true;
                sel = 3;
            }
            else
            {
                scrSfx(soundInactive, 55);
                scr14_MessageSet(scrString("breeder_low_cash"));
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
        o14_Hand.x = 1264 + (64 * sel);
        o14_Hand.y = 352;
    }
    else
    {
        o14_Hand.faceLeft = false;
        o14_Hand.x = 1472;
        o14_Hand.y = 352;
    }
}
