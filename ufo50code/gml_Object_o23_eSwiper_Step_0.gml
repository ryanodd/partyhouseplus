if (!active)
    exit;

if (!init)
{
    if (!place_meeting(x - 3, y, oBlockPar))
        dir = -1;
    
    for (var i = x; i > 0; i -= 8)
    {
        if (place_meeting(i, y, o23_B))
        {
            leftString = i;
            break;
        }
    }
    
    for (var i = x; i < room_width; i += 8)
    {
        if (place_meeting(i, y, o23_B))
        {
            rightString = i;
            break;
        }
    }
    
    init = true;
}

if (state == 0)
{
    image_speed = 0;
    
    if ((++t % 30) == 0)
    {
        image_speed = 0.2;
        state = 1;
    }
}
else if (state == 1)
{
    x += dir;
    
    if (place_meeting(x + (3 * dir), y, oBlockPar))
    {
        dir *= -1;
        state = 0;
    }
}
