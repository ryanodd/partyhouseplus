if (o39__Game.currRoom == 29 && reset == 1)
{
    reset = 0;
    
    if (o39__Game.insanity > 7 && state == 1)
    {
        roll = floor(scrRandom(probability / o39__Game.insanity));
        
        if (roll == 1)
        {
            visible = true;
            alarm[0] = 30;
            state = 2;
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

if (o39__Game.currRoom != 29)
    reset = 1;
