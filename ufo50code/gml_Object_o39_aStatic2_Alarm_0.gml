if (o39__Game.insanity > 6 && o39__Game.state == 0 && o39__Game.currRoom == 26 && state == 0)
{
    roll = floor(scrRandom(probability));
    
    if (roll == 1)
    {
        state = 1;
        visible = true;
        scrSfx(o39__Game.soundTV, 50);
        alarm[0] = 60;
    }
    else
    {
        if (probability > limit)
            probability -= 1;
        
        alarm[0] = 60;
    }
}
else if (o39__Game.state == 0)
{
    visible = false;
    alarm[0] = 60;
}
else
{
    alarm[0] = 60;
}
