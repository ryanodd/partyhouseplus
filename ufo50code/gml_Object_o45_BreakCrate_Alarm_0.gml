if (!place_meeting(x, y + 16, obj_floor))
{
    with (instance_place(x, y - 16, o45_BreakCrate))
        alarm[0] = 5;
    
    y += 16;
    
    with (instance_place(x, y, o45__pAsimov))
    {
        if (x < (other.x + 20))
        {
            do
                x -= 1;
            until (!place_meeting(x, y, other.id));
        }
        else
        {
            do
                x += 1;
            until (!place_meeting(x, y, other.id));
        }
    }
    
    alarm[0] = 5;
}
