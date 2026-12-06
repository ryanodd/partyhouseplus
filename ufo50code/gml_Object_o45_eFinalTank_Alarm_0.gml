if (!instance_exists(o45_eSki) && hp > 0)
{
    var _k = scrChoose(-1, 1);
    
    with (instance_create(o45__Game.areaX - 32, other.y + 8, o45_eSki))
    {
        state = 1;
        fg_bg = _k;
        
        if (other.skis_made > 5)
            worth = 0;
    }
    
    with (instance_create(o45__Game.areaX + o45__Game.areaWidth + 32, other.y + 8, o45_eSki))
    {
        state = 2;
        fg_bg = -_k;
        
        if (other.skis_made > 5)
            worth = 0;
    }
    
    skis_made++;
}

alarm[0] = 1200;
