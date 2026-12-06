if (step > 0)
{
    if (t++ == tFreeze)
    {
        step--;
        image_index = step;
        mask_index = mask[step];
        
        if (step > 0)
            t = tFreeze - tRecover;
        else
            t = 0;
    }
}
