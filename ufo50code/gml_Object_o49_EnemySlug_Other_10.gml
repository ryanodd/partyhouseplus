var child = instance_create(x, y, o49_EnemySlugRed);

with (child)
{
    faceDirection = other.faceDirection + 1;
    
    if (faceDirection > 4)
        faceDirection = 1;
    
    defaultDirection = other.defaultDirection + 1;
    
    if (defaultDirection > 4)
        defaultDirection = 1;
    
    parent = other.id;
}
