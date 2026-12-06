event_inherited();

if (hitTimer)
{
    hitTimer--;
    
    if (hitTimer == 0)
        hurtFlag = false;
}

if (resources == 0)
{
    var shard = instance_create(x + 8, y + 8, o33_Shard);
    
    with (shard)
    {
        vX = -1;
        vY = -1;
        image_index = 2;
    }
    
    shard = instance_create(x + 24, y + 8, o33_Shard);
    
    with (shard)
    {
        vX = 1;
        vY = -1;
        image_index = 2;
    }
    
    shard = instance_create(x + 8, y + 24, o33_Shard);
    
    with (shard)
    {
        vX = -1;
        vY = 1;
        image_index = 2;
    }
    
    shard = instance_create(x + 24, y + 24, o33_Shard);
    
    with (shard)
    {
        vX = 1;
        vY = 1;
        image_index = 2;
    }
    
    instance_destroy();
}
