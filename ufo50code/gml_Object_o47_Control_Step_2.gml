if (screenshake > -1)
{
    set_yview(scrIRandomRange(-2, 2));
    
    if (screenshake-- <= 0)
    {
        set_yview(0);
        screenshake = -1;
    }
}
