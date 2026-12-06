if (o39__Game.state == 0 && o39__Game.currRoom == 28 && state == 0)
{
    roll = floor(scrRandom(probability));
    
    if (roll == 1)
    {
        state = 1;
        visible = true;
        image_single = -1;
        image_speed = 0.1;
        hspeed = 1;
    }
    else
    {
        if (probability > limit)
            probability -= 1;
        
        alarm[0] = 60;
    }
}
else
{
    alarm[0] = 60;
}
