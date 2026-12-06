if (visible == true && reset == 1)
{
    reset = 0;
    
    if (instance_exists(o39_aToyBear))
    {
        if (o39__Game.insanity > 6 && state == 1)
        {
            roll = floor(scrRandom(probability / o39__Game.insanity));
            
            if (roll == 1)
            {
                image_single = 1;
                state = 2;
            }
            else
            {
                image_single = 0;
                
                if (probability > (limit + o39__Game.insanity))
                    probability -= o39__Game.insanity;
            }
        }
        else
        {
            image_single = 0;
            
            if (state == 0)
                state = 1;
        }
    }
    else
    {
        image_single = 2;
    }
}

if (o39__Game.state == 0)
{
    visible = false;
    reset = 1;
}
