if (disabled)
    exit;

if (state == 0)
{
    if (t++ == 90)
    {
        t = 0;
        state = 1;
    }
}
else if (state == 1)
{
    if (t++ == 30)
    {
        t = 0;
        
        for (var i = 3; i >= 0; i--)
            beam[i] = instance_create(x, y - 16 - (16 * i), o46_Beam);
        
        for (var i = 3; i >= 0; i--)
        {
            beam[i].beam[0] = beam[0];
            beam[i].beam[1] = beam[1];
            beam[i].beam[2] = beam[2];
            beam[i].beam[3] = beam[3];
        }
        
        state = 2;
    }
}
else if (state == 2)
{
    if (lock && instance_exists(beam[0]))
        exit;
    
    if (t++ == 60)
    {
        t = 0;
        
        for (var i = 0; i < 4; i++)
        {
            if (instance_exists(beam[i]))
            {
                with (beam[i])
                    instance_destroy();
            }
        }
        
        state = 0;
    }
}
