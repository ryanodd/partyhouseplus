if (hitTimer > 0)
    hitTimer--;

if (resources == 0)
{
    var shard = instance_create(x + 16, y + 16, o33_Shard);
    
    with (shard)
    {
        vX = -1;
        vY = -1;
        image_index = 0;
    }
    
    shard = instance_create(x + 48, y + 16, o33_Shard);
    
    with (shard)
    {
        vX = 1;
        vY = -1;
        image_index = 0;
    }
    
    var hard = instance_create(x + 16, y + 40, o33_Shard);
    
    with (shard)
    {
        vX = -1.5;
        vY = 0;
        image_index = 0;
    }
    
    shard = instance_create(x + 48, y + 40, o33_Shard);
    
    with (shard)
    {
        vX = 1.5;
        vY = 0;
        image_index = 0;
    }
    
    shard = instance_create(x + 16, y + 64, o33_Shard);
    
    with (shard)
    {
        vX = -1;
        vY = 1;
        image_index = 0;
    }
    
    shard = instance_create(x + 48, y + 64, o33_Shard);
    
    with (shard)
    {
        vX = 1;
        vY = 1;
        image_index = 0;
    }
    
    with (o33___Wall)
    {
        if (owner == other.id)
            instance_destroy();
    }
    
    instance_destroy();
}
