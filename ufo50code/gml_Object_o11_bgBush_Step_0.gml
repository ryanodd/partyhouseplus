if (trigger == 1)
{
    if (t-- <= 0)
    {
        t = 5;
        
        if (image_index == 0)
            image_index = 1;
        else
            image_index = 0;
        
        if (step++ >= 5)
        {
            trigger = 0;
            t = 0;
            step = 0;
        }
    }
}
