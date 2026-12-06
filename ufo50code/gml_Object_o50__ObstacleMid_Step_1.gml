var oldNeighbor = neighbor;
neighborHeight = 0;
neighbor = collision_point(x + 8, y + 24, o50__ObstacleHigh, 0, 1);

if (verify(neighbor))
    neighborHeight = 2;

if (!ver(neighbor))
{
    neighbor = collision_point(x + 8, y + 24, o50__ObstacleMid, 0, 1);
    
    if (verify(neighbor))
        neighborHeight = 1;
}

if (neighbor != oldNeighbor)
{
    with (sideWall)
        instance_destroy();
    
    with (platform)
        instance_destroy();
    
    if (neighborHeight == 0)
    {
        sideWall = instance_create(x, y + 24, o50__SideMid);
        platform = instance_create(x, y + 8, o50__MidPlatWide);
    }
    else if (neighborHeight == 1)
    {
        sideWall = -4;
        platform = instance_create(x, y + 8, o50__MidPlatWide);
    }
    else if (neighborHeight == 2)
    {
        sideWall = -4;
        platform = instance_create(x, y + 8, o50__MidPlatNarrow);
    }
}
