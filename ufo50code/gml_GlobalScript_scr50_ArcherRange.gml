function scr50_ArcherRange()
{
    if (!instance_exists(argument[0]))
        exit;
    
    with (argument[0])
    {
        var heightDiff = height - argument[1];
        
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
        else if (heightDiff == -1)
        {
            rMax = floor(rangeMax * 0.8);
            rMin = rangeMin;
        }
        else if (heightDiff <= -2)
        {
            if (argument_count >= 2 && argument[2] <= -8)
                rMax = floor(rangeMax * 0.5);
            else
                rMax = floor(rangeMax * 0.65);
            
            rMin = 0;
        }
        else
        {
            rMax = rangeMax;
            rMin = rangeMin;
        }
    }
}
