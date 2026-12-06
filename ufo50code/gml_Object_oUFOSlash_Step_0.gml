if (!instance_exists(dad))
{
    instance_destroy();
    exit;
}

if (t++ >= 1)
{
    t = 0;
    
    if (step++ < 2)
    {
        image_index = step;
    }
    else
    {
        if (!flip)
        {
            with (dad)
                slash = -4;
        }
        
        instance_destroy();
    }
}

x = dad.x + (10 * face);
y = dad.y;

if (!hit)
    event_user(0);
