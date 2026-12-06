if (subState == 0)
{
    subState = 1;
    selectY = 0;
}

if (subState == 1)
{
    if (pressUp || pressDown)
        selectY = !selectY;
    
    if (fire2pressed)
    {
        if (selectY == 0)
        {
            futureState = STATE_GET_READY;
            prevLevel = level;
        }
        else if (selectY == 1)
        {
            scrExitToTitleScreen();
        }
    }
}
