if (screenTrig == 1)
{
    screenTrig = 2;
    phase = 1;
}

if (phase == 1)
{
    if (t++ >= 60)
    {
        t = 0;
        phase = 2;
    }
}
else if (phase == 2)
{
    if (t++ >= 540)
        instance_destroy();
}
