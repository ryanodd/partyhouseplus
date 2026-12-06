if (delayTick)
{
    delayCount--;
    
    if (delayCount == 0)
        event_user(0);
}
