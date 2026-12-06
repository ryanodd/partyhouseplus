if (dash == 0)
{
    if (button1p)
    {
        dash = -1;
        tDash = 15;
    }
    else if (button2p)
    {
        dash = 1;
        tDash = 15;
    }
}
else
{
    if (tDash-- <= 0)
    {
        tDash = 0;
        dash = 0;
    }
    
    if ((dash == -1 && button2p) || (dash == 1 && button1p))
    {
        if (button1p)
        {
            dash = -1;
            tDash = 15;
        }
        else if (button2p)
        {
            dash = 1;
            tDash = 15;
        }
    }
    else if ((dash == -1 && button1p) || (dash == 1 && button2p))
    {
        face = dash;
        dash = 0;
        tDash = 0;
        dashState = 1;
        
        if (state == 0)
            event_user(2);
        else
            slideBuffer = true;
    }
}
