if (canMove)
{
    if (instance_exists(o12__Game.party[0]))
        target = o12__Game.party[0];
    else
        target = instance_nearest(x, y, o12_Player);
    
    if (forceMove)
    {
        wanderCount = wanderCountMax;
    }
    else
    {
        if (distance_to_point(target.x, target.y) <= 32)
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
    }
    
    n = scrIRandom(3);
    
    if (n == 0)
    {
        if (!position_meeting(x, y - 16, obj_floor) && !position_meeting(x, y - 16, o12_Player) && !position_meeting(x, y - 16, o12_mapHigh) && !position_meeting(x, y - 16, o12_mapLow) && !position_meeting(x, y - 16, o12_mapNPC) && !position_meeting(x, y - 16, o12__Warp))
        {
            moveTimer = 16;
            deltaX = 0;
            deltaY = -1;
        }
    }
    else if (n == 1)
    {
        if (!position_meeting(x, y + 16, obj_floor) && !position_meeting(x, y + 16, o12_Player) && !position_meeting(x, y + 16, o12_mapHigh) && !position_meeting(x, y + 16, o12_mapLow) && !position_meeting(x, y + 16, o12_mapNPC) && !position_meeting(x, y + 16, o12__Warp))
        {
            moveTimer = 16;
            deltaX = 0;
            deltaY = 1;
        }
    }
    else if (n == 2)
    {
        if (!position_meeting(x - 16, y, obj_floor) && !position_meeting(x - 16, y, o12_Player) && !position_meeting(x - 16, y, o12_mapHigh) && !position_meeting(x - 16, y, o12_mapLow) && !position_meeting(x - 16, y, o12_mapNPC) && !position_meeting(x - 16, y, o12__Warp))
        {
            moveTimer = 16;
            deltaX = -1;
            deltaY = 0;
        }
    }
    else if (n == 3)
    {
        if (!position_meeting(x + 16, y, obj_floor) && !position_meeting(x + 16, y, o12_Player) && !position_meeting(x + 16, y, o12_mapHigh) && !position_meeting(x + 16, y, o12_mapLow) && !position_meeting(x + 16, y, o12_mapNPC) && !position_meeting(x + 16, y, o12__Warp))
        {
            moveTimer = 16;
            deltaX = 1;
            deltaY = 0;
        }
    }
    
    dir = n;
    forceMove = false;
}
