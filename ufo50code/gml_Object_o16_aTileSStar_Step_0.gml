if (state == 0)
{
    if (t++ >= 60)
    {
        t = 0;
        
        if (scrIRandomRange(0, 15) == 0)
        {
            img = 0;
            state++;
        }
    }
}
else if (state == 1)
{
    if (t++ >= 2)
    {
        t = 0;
        img++;
        
        if (img > 4)
            state = 0;
    }
}
