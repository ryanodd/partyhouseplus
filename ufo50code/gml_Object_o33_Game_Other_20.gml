if (subState == 0)
{
    subState++;
    set_view(0, 0);
    messageImage = 0;
    birdX = 384;
    birdY = 80;
    
    if (metaMode == META_STREAK)
        scrMessageSet(scrStringExt("streak_desc", "*", 192, 0));
    else if (lvl <= NUM_LEVELS)
        scrMessageSet(lvlDescription);
    else
        scrMessageSet(scrStringExt("ending", "*", 192, 0));
    
    scrMessageInsertBreaks(192);
    messageState = 0;
}
else if (subState == 1)
{
    if (fire2pressed)
    {
        messageState = 3;
        subState = 3;
        birdX = -100;
        exit;
    }
    
    birdX -= 2;
    
    if (birdX <= 176 && messageState == 0)
    {
        scrSfx(soundBirdMail, 50);
        messageState = 1;
    }
    
    if (birdX < -16 && messageState == 1)
    {
        messageState = 2;
        subState++;
    }
}
else if (subState == 2)
{
    if (fire2pressed)
    {
        messageState = 3;
        subState++;
    }
}
else if (subState == 3)
{
    if (stateTimer == 0 && messageImage == 0)
        scrBGM(bgm33_briefing);
    
    stateTimer++;
    
    if (stateTimer >= 8)
    {
        stateTimer = 0;
        messageImage++;
        
        if (messageImage >= 6)
        {
            subState++;
            messageState = 4;
        }
    }
}
else if (subState == 4)
{
    if (fire2pressed && textMessagePos < textMessageLength)
    {
        textMessagePos = textMessageLength;
    }
    else if (fire2pressed)
    {
        muteBGM();
        scrSfx(soundScroll, 50);
        subState++;
    }
}
else if (subState == 5)
{
    messageState = 3;
    stateTimer++;
    
    if (stateTimer >= 8)
    {
        stateTimer = 0;
        messageImage--;
        
        if (messageImage == 0)
        {
            subState++;
            messageState = 5;
        }
    }
}
else if (subState == 6)
{
    if (metaMode == META_STREAK)
    {
        futureState = STATE_WAR_SETUP;
    }
    else if (lvl > NUM_LEVELS)
    {
        futureState = STATE_ENDING;
    }
    else
    {
        midScenario = true;
        mode = MODE_WAR;
        futureState = STATE_WAR_SETUP;
    }
}
