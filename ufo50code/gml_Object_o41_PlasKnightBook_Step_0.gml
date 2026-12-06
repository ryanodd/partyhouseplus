event_inherited();

if (talking)
{
    with (o41_Game)
    {
        if (eventTracker[EVENT_LEARNED_ABOUT_BASE_BUILDING] == false)
            eventTracker[EVENT_LEARNED_ABOUT_BASE_BUILDING] = true;
    }
}
