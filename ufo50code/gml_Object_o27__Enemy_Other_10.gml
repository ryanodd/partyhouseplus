while (true)
{
    if (dir == 0)
    {
        if (place_meeting(x, y - 16, obj_floor))
            dir++;
        else if (position_meeting(x + 8, (y + 8) - 16, o27__Active))
            dir++;
        else
            break;
    }
    else if (dir == 1)
    {
        if (place_meeting(x, y + 16, obj_floor))
            dir++;
        else if (position_meeting(x + 8, y + 8 + 16, o27__Active))
            dir++;
        else
            break;
    }
    else if (dir == 2)
    {
        if (place_meeting(x - 16, y, obj_floor))
            dir++;
        else if (position_meeting((x + 8) - 16, y + 8, o27__Active))
            dir++;
        else
            break;
    }
    else if (dir == 3)
    {
        if (place_meeting(x + 16, y, obj_floor))
            dir = 0;
        else if (position_meeting(x + 8 + 16, y + 8, o27__Active))
            dir = 0;
        else
            break;
    }
    
    if (dir == td)
    {
        canMove = false;
        break;
    }
}
