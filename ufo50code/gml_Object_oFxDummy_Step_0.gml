if (flickerMode)
{
    flicker++;
    
    if (flicker >= (flickerOn + flickerOff))
        flicker = 0;
}
