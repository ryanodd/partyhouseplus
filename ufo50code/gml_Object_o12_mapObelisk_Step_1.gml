if (broken == 0 && !activate)
{
    if (num == 1 && o12__Game.storyObelisk1 == 1)
        broken = 1;
    
    if (num == 2 && o12__Game.storyObelisk2 == 1)
        broken = 1;
    
    if (num == 3 && o12__Game.storyObelisk3 == 1)
        broken = 1;
    
    if (broken == 1)
    {
        with (instance_nearest(x, y, o12_mapNoFly))
            instance_destroy();
    }
}
