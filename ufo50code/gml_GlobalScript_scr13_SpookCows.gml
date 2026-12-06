function scr13_SpookCows(arg0, arg1)
{
    var soundX = arg0;
    var soundY = arg1;
    
    with (o13_Cow)
    {
        if (abs(soundX - (x + 24)) <= COW_HEARING_RANGE && !spooked)
            event_user(0);
    }
}
