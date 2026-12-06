if (bufferedDeactivation)
{
    bufferedDeactivation = false;
    
    if (active)
        event_user(1);
}
