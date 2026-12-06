if (substate == 0)
{
    substate = 1;
    scrSfx(sfx_transition02, 10);
    
    with (o14_Hand)
        visible = false;
    
    if (prevstate == STATE_TURN_SETUP)
    {
        sel = 2;
        subsel = 0;
        scrTransition(6, 32, 0, -1, 1);
    }
    else if (prevstate == STATE_TURN_INFO)
    {
        sel = 1;
        subsel = 1;
    }
    else if (prevstate == STATE_TURN_THUG)
    {
        sel = 2;
        subsel = 1;
    }
    else if (prevstate == STATE_TURN_LOAN_SHARK)
    {
        sel = 3;
        subsel = 1;
    }
    else if (prevstate == STATE_TURN_SPONSOR)
    {
        sel = 1;
        subsel = 2;
        
        if (stable[0] != -4 && stable[1] != -4)
            sel = 2;
    }
    else if (prevstate == STATE_TURN_STABLE)
    {
        sel = 2;
        subsel = 2;
    }
    
    set_view(384, 0);
    
    if (bet[currPlayer] > scr14_GetCash(currPlayer))
        bet[currPlayer] = scr14_GetCash(currPlayer);
    
    if (bet[currPlayer] < 10)
        bet[currPlayer] = 10;
}

if (scrTransitionDone())
{
    if (!musicTrig)
    {
        scrBGM(bgm14_gameplay);
        musicTrig = true;
    }
    
    with (o14_Hand)
        visible = true;
}

var pPos = sel + (subsel * 10);

if (pressLeft)
    sel--;

if (pressRight)
    sel++;

if (pressUp)
    subsel--;

if (pressDown)
    subsel++;

if (sel < 0)
    sel = 3;

if (sel > 3)
    sel = 0;

if (subsel < 0)
    subsel = 2;

if (subsel > 2)
    subsel = 0;

repeat (2)
{
    if (stable[0] == -4 && stable[1] == -4)
    {
        if (sel == 2 && subsel == 2)
        {
            if (pressLeft)
                sel--;
            
            if (pressRight)
                sel++;
            
            if (pressUp)
                subsel--;
            
            if (pressDown)
                subsel++;
            
            if (sel < 0)
                sel = 3;
            
            if (sel > 3)
                sel = 0;
            
            if (subsel < 0)
                subsel = 2;
            
            if (subsel > 2)
                subsel = 0;
        }
    }
    
    if ((stable[0] != -4 && stable[1] != -4) || numSponsees == 0)
    {
        if (sel == 1 && subsel == 2)
        {
            if (pressLeft)
                sel--;
            
            if (pressRight)
                sel++;
            
            if (pressUp)
                subsel--;
            
            if (pressDown)
                subsel++;
            
            if (sel < 0)
                sel = 3;
            
            if (sel > 3)
                sel = 0;
            
            if (subsel < 0)
                subsel = 2;
            
            if (subsel > 2)
                subsel = 0;
        }
    }
}

if (pPos != (sel + (subsel * 10)))
{
}

if (fire2)
{
    holdCounter++;
    
    if (holdCounter >= holdThreshold)
    {
        if ((sel == 1 && subsel == 0) || (sel == 2 && subsel == 0))
        {
            holdCounter = 0;
            fire2pressed = true;
            holdThreshold--;
        }
    }
}
else
{
    holdCounter = 0;
    holdThreshold = 16;
}

if (fire2pressed)
{
    if (sel == 0)
    {
        if (qBet[currPlayer] != subsel)
        {
            scrSfx(sfx_navi04, 30);
            qBet[currPlayer] = subsel;
        }
    }
    else if (sel == 1 && subsel == 0)
    {
        if (bet[currPlayer] > 10)
        {
            scrSfx(sfx_select06, 25);
            bet[currPlayer] -= 10;
            
            if (bet[currPlayer] < 10)
                bet[currPlayer] = 10;
        }
    }
    else if (sel == 2 && subsel == 0)
    {
        if (bet[currPlayer] < scr14_GetCash(currPlayer) && bet[currPlayer] < maxBet)
        {
            scrSfx(sfx_select06, 25);
            bet[currPlayer] += 10;
            
            if (bet[currPlayer] > scr14_GetCash(currPlayer))
                bet[currPlayer] = scr14_GetCash(currPlayer);
            
            if (bet[currPlayer] > maxBet)
                bet[currPlayer] = maxBet;
        }
    }
    else if (sel == 3 && subsel == 0)
    {
        if (bet[currPlayer] < scr14_GetCash(currPlayer) && bet[currPlayer] < maxBet)
        {
            scrSfx(sfx_select06, 25);
            bet[currPlayer] = maxBet;
            
            if (bet[currPlayer] > scr14_GetCash(currPlayer))
                bet[currPlayer] = scr14_GetCash(currPlayer);
        }
    }
    else if (sel == 1 && subsel == 1)
    {
        scrSfx(soundSelect, 50);
        scr14_ChangeState(STATE_TURN_INFO);
        exit;
    }
    else if (sel == 2 && subsel == 1)
    {
        scrSfx(soundSelect, 50);
        scr14_ChangeState(STATE_TURN_THUG);
        exit;
    }
    else if (sel == 3 && subsel == 1)
    {
        scrSfx(soundSelect, 50);
        scr14_ChangeState(STATE_TURN_LOAN_SHARK);
        exit;
    }
    else if (sel == 1 && subsel == 2)
    {
        scrSfx(soundSelect, 50);
        scr14_ChangeState(STATE_TURN_SPONSOR);
        exit;
    }
    else if (sel == 2 && subsel == 2)
    {
        scrSfx(soundSelect, 50);
        scr14_ChangeState(STATE_TURN_STABLE);
        exit;
    }
    else if (sel == 3 && subsel == 2)
    {
        muteBGM();
        scr14_ChangeState(STATE_TURN_SETUP);
        exit;
    }
}

if (!instance_exists(o14_Hand))
    exit;

if (sel == 0)
{
    o14_Hand.faceLeft = true;
    o14_Hand.x = 464;
    o14_Hand.y = 56 + (68 * subsel);
}
else
{
    o14_Hand.faceLeft = false;
    o14_Hand.x = 608 + (48 * (sel - 1));
    o14_Hand.y = 120 + (32 * subsel);
}
