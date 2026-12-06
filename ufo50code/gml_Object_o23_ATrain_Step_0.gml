if (!init)
{
    for (var i = 0; i < image_xscale; i++)
        img[i] = -1;
    
    init = true;
}

if (t++ >= 4)
{
    t = 0;
    
    for (var i = 0; i < image_xscale; i++)
    {
        if (img[i] == -1)
        {
            if (scrIRandomRange(0, 63) == 0)
                img[i] = 0;
        }
        else
        {
            img[i]++;
            
            if (img[i] > 2)
                img[i] = -1;
        }
    }
}
