if (z == 0)
{
    if (eaterCount > 0 && eatMush)
    {
        scrSfx(sfx_die00, 60);
        scrFFrame(8);
        obj = instance_create(other.x + 8, other.y + 8, o27_Points);
        obj.val = 10 + (eaten * 10);
        obj.val *= multiplier;
        o27__Game.myScore += obj.val;
        eaten += 1;
        
        if (eaten > o27__Game.mostEaten)
            o27__Game.mostEaten = eaten;
        
        totalEaten += 1;
        
        if (totalEaten > o27__Game.mostEatenTotal)
            o27__Game.mostEatenTotal = totalEaten;
        
        with (other)
            instance_destroy();
    }
    else
    {
        with (o27__Game)
            event_perform(ev_other, ev_user1);
    }
}
