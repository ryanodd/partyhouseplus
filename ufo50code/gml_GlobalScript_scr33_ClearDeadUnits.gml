function scr33_ClearDeadUnits()
{
    for (var p = 1; p <= 2; p++)
    {
        var i = 0;
        
        while (!ds_list_empty(battleList[p]))
        {
            var tmpDisc = ds_list_find_value(battleList[p], i);
            
            if (instance_exists(tmpDisc))
            {
                if (tmpDisc.dead || tmpDisc.drowned || tmpDisc.fogged)
                {
                    ds_list_delete(battleList[p], i);
                    i = 0;
                    continue;
                }
            }
            
            i++;
            
            if (i == ds_list_size(battleList[p]))
                break;
        }
    }
    
    with (o33__Unit)
    {
        if (dead || drowned || fogged)
            instance_destroy();
    }
    
    with (o33__Projectile)
    {
        var dieEffect = scrFX(s33_ExplosionBig, 0.2, x + radius, y + radius);
        instance_destroy();
    }
}
