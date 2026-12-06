if (subState == 0)
{
    scrSfx(soundText, 50, true);
    textSoundTrig = true;
    scrSaveGame(0);
    subState++;
    set_view(0, 0);
    scr29_ClearLevel();
    endImage = 0;
    scrMessageSet(scrString("ending_1"));
    scrMessageInsertBreaks(144);
}
else if (subState == 1)
{
    if (textSoundTrig && textMessagePos == textMessageLength)
    {
        mute(soundText);
        textSoundTrig = false;
    }
    
    if (fire2pressed && textMessagePos < textMessageLength)
    {
        mute(soundText);
        textSoundTrig = false;
        textMessagePos = textMessageLength;
    }
    else if (fire2pressed)
    {
        scrSfx(soundText, 50, true);
        textSoundTrig = true;
        endImage++;
        subState++;
        scrMessageSet(scrString("ending_2"));
        scrMessageInsertBreaks(144);
    }
    else if (fire1pressed)
    {
        subState = 10;
    }
}
else if (subState == 2)
{
    if (textSoundTrig && textMessagePos == textMessageLength)
    {
        mute(soundText);
        textSoundTrig = false;
    }
    
    if (fire2pressed && textMessagePos < textMessageLength)
    {
        mute(soundText);
        textSoundTrig = false;
        textMessagePos = textMessageLength;
    }
    else if (fire2pressed)
    {
        scrSfx(soundText, 50, true);
        textSoundTrig = true;
        subState++;
        scrMessageSet(scrString("ending_3"));
        scrMessageInsertBreaks(144);
    }
    else if (fire1pressed)
    {
        subState = 10;
    }
}
else if (subState == 3)
{
    if (textSoundTrig && textMessagePos == textMessageLength)
    {
        mute(soundText);
        textSoundTrig = false;
    }
    
    if (fire2pressed && textMessagePos < textMessageLength)
    {
        mute(soundText);
        textSoundTrig = false;
        textMessagePos = textMessageLength;
    }
    else if (fire2pressed)
    {
        endImage++;
        subState++;
        scrMessageSet("");
    }
    else if (fire1pressed)
    {
        subState = 10;
    }
}
else if (subState == 4)
{
    if (fire2pressed || fire1pressed)
        subState = 10;
}

if (subState == 10)
{
    mute(soundText);
    textSoundTrig = false;
    futureState = STATE_CREDITS;
    scrMessageSet("");
}
