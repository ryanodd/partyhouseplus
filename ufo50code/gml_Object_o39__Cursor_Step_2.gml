if (instance_exists(o39_aKiller) && !instance_exists(o39_BloodSplat))
{
    if (rand(1, 3) == 1)
    {
        xVel += (rand(0, 10) * 0.1);
        yVel += (rand(0, 10) * 0.1);
        
        if (rand(1, 2) == 1)
            xVel *= -1;
        
        if (rand(1, 2) == 1)
            yVel *= -1;
    }
}

o39__Game.skipSave = false;
