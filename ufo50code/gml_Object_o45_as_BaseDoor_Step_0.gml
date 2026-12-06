hitCount = max(hitCount - 1, 0);

if (openCount > 0)
{
    openCount = approach(openCount, sprite_height, 1);
    
    if (openCount == sprite_height)
    {
        openCount = 0;
        hitCount = 0;
        hp = hpMax;
        
        with (o45__pAsimov)
        {
            if (in_cutscene < 7)
                in_cutscene = 7;
        }
        
        instance_deactivate_object(id);
    }
}
