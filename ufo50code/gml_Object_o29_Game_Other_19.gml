if (subState == 0)
{
    scrSfx(soundText, 50, true);
    textSoundTrig = true;
    subState++;
    set_view(0, 0);
    scr29_ClearLevel();
    scrMessageSet(scrString("intermission_1"));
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
        subState = 10;
    }
    else if (fire1pressed)
    {
        subState = 10;
    }
}
else if (subState == 2)
{
    if (fire2pressed && textMessagePos < textMessageLength)
    {
        textMessagePos = textMessageLength;
    }
    else if (fire2pressed)
    {
        subState = 10;
        scrMessageSet("");
    }
    else if (fire1pressed)
    {
        subState = 10;
    }
}

if (subState == 10)
{
    mute(soundText);
    textSoundTrig = false;
    futureState = STATE_LEVEL_INTRO;
    scrMessageSet("");
}
