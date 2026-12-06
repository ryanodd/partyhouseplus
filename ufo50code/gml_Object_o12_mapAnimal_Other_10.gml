if (canMove)
{
    target = instance_nearest(x, y, o12_Player);
    
    if (distance_to_point(target.x, target.y) <= 16)
        exit;
    
    if (wanderCount > 0)
    {
        wanderCount -= 1;
        exit;
    }
    else
    {
        wanderCount = wanderCountMax;
    }
    
    n = scrIRandom(3);
    
    if (n == 0)
    {
        if (!instance_position(x, y - 16, obj_floor) && !instance_position(x, y - 16, o12_Player) && !instance_position(x, y - 16, o12_mapHigh) && !instance_position(x, y - 16, o12_mapLow))
        {
            moveTimer = 16;
            deltaX = 0;
            deltaY = -1;
        }
    }
    else if (n == 1)
    {
        if (!instance_position(x, y + 16, obj_floor) && !instance_position(x, y + 16, o12_Player) && !instance_position(x, y + 16, o12_mapHigh) && !instance_position(x, y + 16, o12_mapLow))
        {
            moveTimer = 16;
            deltaX = 0;
            deltaY = 1;
        }
    }
    else if (n == 2)
    {
        if (!instance_position(x - 16, y, obj_floor) && !instance_position(x - 16, y, o12_Player) && !instance_position(x - 16, y, o12_mapHigh) && !instance_position(x - 16, y, o12_mapLow))
        {
            moveTimer = 16;
            deltaX = -1;
            deltaY = 0;
        }
    }
    else if (n == 3)
    {
        if (!instance_position(x + 16, y, obj_floor) && !instance_position(x + 16, y, o12_Player) && !instance_position(x + 16, y, o12_mapHigh) && !instance_position(x + 16, y, o12_mapLow))
        {
            moveTimer = 16;
            deltaX = 1;
            deltaY = 0;
        }
    }
    
    dir = n;
}
