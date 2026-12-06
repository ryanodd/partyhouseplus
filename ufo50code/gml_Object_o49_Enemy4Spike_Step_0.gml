event_inherited();

if (spikes[UP] && !fireSpikes)
{
    for (var i = x; i <= 384; i += 24)
    {
        if (instance_place(i, y, o49__Wall) || instance_place(i, y, o49_SwitchWallUp))
            break;
        
        if (instance_place(i, y, o49_Racer))
        {
            fireSpikes = true;
            fireCounter = 10;
        }
    }
    
    for (var i = x; i >= 0; i -= 24)
    {
        if (instance_place(i, y, o49__Wall) || instance_place(i, y, o49_SwitchWallUp))
            break;
        
        if (instance_place(i, y, o49_Racer))
        {
            fireSpikes = true;
            fireCounter = 10;
        }
    }
    
    for (var i = y; i <= 216; i += 24)
    {
        if (instance_place(x, i, o49__Wall) || instance_place(x, i, o49_SwitchWallUp))
            break;
        
        if (instance_place(x, i, o49_Racer))
        {
            fireSpikes = true;
            fireCounter = 10;
        }
    }
    
    for (var i = y; i >= 0; i -= 24)
    {
        if (instance_place(x, i, o49__Wall) || instance_place(x, i, o49_SwitchWallUp))
            break;
        
        if (instance_place(x, i, o49_Racer))
        {
            fireSpikes = true;
            fireCounter = 10;
        }
    }
}

if (fireSpikes)
{
    if (fireCounter)
    {
        fireCounter--;
    }
    else if (fireCounter == 0)
    {
        with (o49_Game)
            scrSfx(soundSpikeGun, 5);
        
        for (var i = 1; i <= 4; i++)
            spikes[i] = false;
        
        fireSpikes = false;
        
        for (var i = 0; i <= 270; i += 90)
        {
            var spike = instance_create(x + (8 * dcos(i)), y - (8 * dsin(i)), o49_Spike);
            
            with (spike)
            {
                image_angle = i;
                direction = i;
                speed = 1.5;
                owner = other.id;
            }
        }
    }
}
