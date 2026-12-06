function scr50_BomberRange(arg0, arg1)
{
    if (!instance_exists(arg0))
        exit;
    
    with (arg0)
    {
        var heightDiff = height - arg1;
        
        if (heightDiff >= 2)
        {
            rMax = floor(rangeMax * 1.4);
            rMin = 0;
        }
        else if (heightDiff == 1)
        {
            rMax = floor(rangeMax * 1.2);
            rMin = rangeMin;
        }
        else if (heightDiff == 0)
        {
            rMax = floor(rangeMax * 1.2);
            rMin = 16;
        }
        else if (heightDiff == -1)
        {
            rMax = floor(rangeMax * 0.8);
            rMin = rangeMin;
        }
        else if (heightDiff <= -2)
        {
            rMax = floor(rangeMax * 0.5);
            rMin = 0;
        }
        else
        {
            rMax = rangeMax;
            rMin = rangeMin;
        }
    }
}
