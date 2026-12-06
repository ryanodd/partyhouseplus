if (!init)
{
    if (num != global.g16_tankCurr)
    {
        active = true;
        image_index = num;
    }
    else
    {
        active = false;
        image_index = 5;
    }
    
    init = true;
}
