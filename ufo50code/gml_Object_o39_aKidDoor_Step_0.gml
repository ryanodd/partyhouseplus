if (o39__Game.currRoom == 6 && reset == 1 && !instance_exists(o39_aDarkness))
{
    reset = 0;
    
    if (o39__Game.insanity > 6 && state == 1)
    {
        roll = floor(scrRandom(probability / o39__Game.insanity));
        
        if (roll == 1)
        {
            visible = true;
            alarm[0] = 60;
        }
        else if (probability > (limit + o39__Game.insanity))
        {
            probability -= o39__Game.insanity;
        }
    }
    else if (state == 0)
    {
        state = 1;
    }
}

if (o39__Game.currRoom != 6)
    reset = 1;
