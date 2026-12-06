if (o39__Game.currRoom == 5 && reset == 1)
{
    reset = 0;
    
    if (o39__Game.insanity > 6 && state == 1)
    {
        roll = floor(scrRandom(probability / o39__Game.insanity));
        
        if (roll == 1)
            visible = true;
        else if (probability > (limit + o39__Game.insanity))
            probability -= o39__Game.insanity;
    }
    else if (state == 0)
    {
        state = 1;
    }
}

if (o39__Game.currRoom != 5)
    reset = 1;
