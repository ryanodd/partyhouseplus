if (subState == 0)
{
    subState = 1;
    titleY = 0;
}

if (subState == 1)
{
    if (pressUp || pressDown)
    {
        scrSfx(soundMenuNavi, 10);
        
        if (pressUp || pressDown)
            titleY = !titleY;
    }
    
    if (fire2pressed)
    {
        scrSfx(soundMenuSelect, 15);
        
        if (titleY == 0)
            mode = MODE_NORMAL;
        else
            mode = MODE_DRAFT;
        
        subState = 2;
    }
}

if (subState == 2)
{
    stateTimer++;
    
    if (stateTimer >= 48)
    {
        if (mode == MODE_NORMAL)
            futureState = STATE_CHAR_SELECT;
        else
            futureState = STATE_DRAFT;
    }
}
