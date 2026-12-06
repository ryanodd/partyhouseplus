if (state == 1)
{
    if (t++ == 8)
    {
        t = 0;
        
        if (image_index == 1)
            image_index = 2;
        else
            image_index = 1;
    }
}
