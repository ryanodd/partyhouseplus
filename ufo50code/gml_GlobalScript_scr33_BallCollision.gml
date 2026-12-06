function scr33_BallCollision(arg0, arg1)
{
    with (o33___Ball)
    {
        if (id == other.id)
            continue;
        
        if (ghost)
            continue;
        
        if (id == other.ignoreID)
            continue;
        
        var dist = point_distance(pX + vX, pY + vY, arg0, arg1);
        var both_radii = radius + other.radius;
        
        if (dist < both_radii)
            return id;
    }
    
    return instance_place(arg0 - radius, arg1 - radius, o33___Wall);
}
