if (!operational)
    exit;

if (!init)
{
    if (state == 0)
        image_index = 1;
    
    init = true;
}

if (state == 0)
{
    t++;
    
    if (t == 4)
    {
        image_index = 1;
    }
    else if (t == 60)
    {
        t = 0;
        image_index = 2;
    }
}
