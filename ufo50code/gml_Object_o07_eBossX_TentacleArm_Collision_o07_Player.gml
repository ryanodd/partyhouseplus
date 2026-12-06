with (other)
{
    if ((y - 16) > other.y)
    {
        repeat (8)
        {
            if (!place_meeting(x, y + 1, obj_floor))
                y++;
            else
                break;
        }
        
        vspd = max(vspd, 0);
        exit;
    }
    else if ((y + 16) < other.y)
    {
        repeat (8)
        {
            if (!place_meeting(x, y - 1, obj_floor))
                y--;
            else
                break;
        }
        
        vspd = min(vspd, 0);
        exit;
    }
}
