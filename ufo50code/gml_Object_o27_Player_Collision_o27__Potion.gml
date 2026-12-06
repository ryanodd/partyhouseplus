if (z == 0 && other.yOff < 1)
{
    scrSfx(sfx_special02, 50);
    
    if (eaterCount == 0)
        eaten = 0;
    
    eaterCount = eaterCountMax;
    
    if (other.type > 0)
        multiplier += 1;
    
    if (other.type > 1)
        eatMush = true;
    
    if (other.type > 2)
    {
        with (o27__Game)
            event_perform(ev_other, ev_user0);
    }
    
    o27__Game.alarm[1] = -1;
    
    with (other)
        instance_destroy();
}
