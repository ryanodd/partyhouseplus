if (subState == 0)
{
    scrBGM(bgm42_ending);
    subState = 1;
    scrMessageSet("");
    scrTransition(15, 32, 0, -20, true);
    
    if (challenge == CHALLENGE_HARDEST && char[0] == CHAR_DONKUS && alt[0])
        metaTrigger = true;
    else
        metaTrigger = false;
}

if (subState == 1)
{
    if (scrTransitionDone())
    {
        stateTimer++;
        
        if (stateTimer >= 24)
        {
            stateTimer = 0;
            subState = 2;
        }
    }
}

if (subState == 2)
{
    stateTimer++;
    
    if (stateTimer >= 64)
    {
        stateTimer = 0;
        subState = 3;
    }
}

if (subState == 3)
{
    stateTimer++;
    
    if (stateTimer >= 64)
    {
        stateTimer = 0;
        subState = 4;
    }
}

if (subState == 4)
{
    stateTimer++;
    
    if (stateTimer >= 64)
    {
        stateTimer = 0;
        subState = 5;
        
        if (!metaTrigger)
            scrMessageSet(scrStringExt(charEndingText[char[0]], 0, 128, 0));
        else
            scrMessageSet(scrStringManual("game_meta_message_42", 0));
        
        scrMessageInsertBreaks(128);
    }
}

if (subState == 5)
{
    metaTrigger = false;
    
    if (textMessagePos < textMessageLength)
        stateTimer++;
    else
        subState = 6;
}

if (subState == 6)
{
    if (fire2pressed)
    {
        scrTransition(15, 32, 0, -20, false);
        subState = 7;
    }
}

if (subState == 7)
{
    if (scrTransitionDone())
        futureState = STATE_CREDITS;
}
