if (substate == 0)
{
    substate = 1;
    tSpeak = 20;
    set_view(1536, 224);
    sel = 1;
    subsel = 1;
    scr14_MessageSet(scrString("trainer_greeting"));
}

if (tSpeak != -1)
{
    if (tSpeak-- <= 0)
    {
        scrSfx(sfx_speak04a, 70);
        tSpeak = -1;
    }
}

var pPos = sel + (subsel * 10);
var oldSel = sel;
var oldSubsel = subsel;

if (pressLeft)
    sel--;

if (pressRight)
    sel++;

if (sel > 1)
{
    sel = 0;
    subsel = 1;
}

if (sel < 0)
{
    sel = 1;
    subsel = 1;
}

if (sel == 0)
{
    do
    {
        if (pressUp)
            subsel--;
        
        if (pressDown)
            subsel++;
        
        if (subsel < 0)
            subsel = 1;
        
        if (subsel > 1)
            subsel = 0;
    }
    until (subsel == 1 || stable[1 - subsel] != -4);
}

if (sel == 1)
{
    if (pressUp || pressDown)
    {
        sel = 0;
        subsel = 1;
    }
}

if (stable[0] == -4 && stable[1] == -4)
{
    sel = 1;
    subsel = 1;
}

if (pPos != (sel + (subsel * 10)))
{
}

var selQ = 1 - subsel;
trainCost = TRAIN_COST;

if ((stable[selQ].qSpeed + TRAIN_AMOUNT) > SPEED_UPPER)
    trainCost += (((stable[selQ].qSpeed + TRAIN_AMOUNT) - SPEED_UPPER) * TRAIN_COST);

if (sel != oldSel || subsel != oldSubsel)
{
    if (sel != 1)
    {
        if (stableRetired[selQ])
            scr14_MessageSet(scrString("trainer_no_upcoming_races"));
        else if (!stable[selQ].trained)
            scr14_MessageSet(scrStringExt("trainer_select_1", stable[selQ].name, 0, 0));
        else
            scr14_MessageSet(scrStringExt("trainer_select_2", stable[selQ].name, 0, 0));
    }
    else
    {
        scr14_MessageSet(scrString("trainer_goodbye"));
        
        for (var i = 0; i < 2; i++)
        {
            if (stable[i] != -4)
            {
                if (!stable[i].trained)
                    scr14_MessageSet(scrString("trainer_warning"));
            }
        }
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
    if (sel == 0)
    {
        if (stableRetired[selQ])
        {
            scr14_MessageSet(scrString("trainer_retired"));
        }
        else if (scr14_GetCash(currPlayer) >= trainCost && !stable[selQ].trained)
        {
            scrSfx(sfx_speak04b, 71);
            var r = scrIRandomRange(1, 2);
            
            if (r == 1)
                scr14_MessageSet(scrString("trainer_train_1"));
            else
                scr14_MessageSet(scrString("trainer_train_2"));
            
            scr14_ChangeCash(currPlayer, -trainCost);
            trainDelta[selQ] = TRAIN_AMOUNT;
            stable[selQ].trained = true;
        }
        else if (stable[selQ].trained)
        {
            scrSfx(soundInactive, 55);
            scr14_MessageSet(scrStringExt("trainer_already_trained", stable[selQ].name, 0, 0));
        }
        else
        {
            scrSfx(soundInactive, 55);
            scr14_MessageSet(scrString("trainer_low_cash"));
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

if (sel == 0)
{
    o14_Hand.faceLeft = false;
    o14_Hand.x = 1656;
    o14_Hand.y = 288 + (40 * subsel);
}
else
{
    o14_Hand.faceLeft = false;
    o14_Hand.x = 1856;
    o14_Hand.y = 352;
}
