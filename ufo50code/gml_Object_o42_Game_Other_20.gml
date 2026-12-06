if (subState == 0)
{
    subState = 1;
    scrTransition(15, 32, 0, -20, true);
    scrMessageSet("");
    cutIndex = 0;
    NUM_PARAGRAPHS = 3;
    
    for (var i = 1; i <= NUM_PARAGRAPHS; i++)
        cutParagraph[i] = scrString("cutscene_" + string(i));
}

if (subState == 1)
{
    if (scrTransitionDone())
    {
        stateTimer++;
        
        if (stateTimer >= 24)
            subState = 2;
    }
}

if (subState == 2)
{
    cutIndex++;
    scrMessageSet(cutParagraph[cutIndex]);
    scrMessageInsertBreaks(224);
    subState = 3;
    stateTimer = 0;
}

if (subState == 3)
{
    if (fire2pressed)
    {
        subState = 5;
        cutIndex = 4;
        exit;
    }
    
    if (textMessagePos < textMessageLength)
    {
        if ((string_char_at(textMessageFull, textMessagePos) == " " || string_char_at(textMessageFull, textMessagePos) == ".") && (string_char_at(textMessageFull, textMessagePos - 1) == " " || string_char_at(textMessageFull, textMessagePos - 1) == "."))
            stateTimer = -1;
        else if ((stateTimer % 8) == 0)
            scrSfx(soundText, 20);
        
        stateTimer++;
    }
    else
    {
        subState = 4;
        stateTimer = 0;
    }
}

if (subState == 4)
{
    if (fire2pressed)
    {
        subState = 5;
        cutIndex = 4;
        exit;
    }
    
    if (cutIndex == NUM_PARAGRAPHS)
    {
        subState = 5;
        exit;
    }
    
    if (stateTimer++ >= 48)
    {
        stateTimer = 0;
        subState = 2;
    }
}

if (subState == 5)
{
    if (fire2pressed)
    {
        subState = 6;
        scrTransition(15, 32, 0, -20, false);
    }
}

if (subState == 6)
{
    if (scrTransitionDone())
        futureState = STATE_LEVEL_INTRO;
}
