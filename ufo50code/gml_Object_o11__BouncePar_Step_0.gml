if (bnce == 1)
{
    if (t++ >= 8)
    {
        t = 0;
        image_index = 0;
        bnce++;
    }
}
else if (bnce == 2)
{
    if (t++ >= 2)
    {
        t = 0;
        
        if (image_index == 0)
            image_index = 1;
        else
            image_index = 0;
        
        if (step++ >= 3)
        {
            if (hidden)
                visible = false;
            
            step = 0;
            bnce = 0;
        }
    }
}
