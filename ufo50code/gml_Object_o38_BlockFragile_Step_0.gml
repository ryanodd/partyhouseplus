if (state == 0)
{
    if (place_meeting(x, y + 1, o38_Ladder))
    {
        instance_destroy();
        exit;
    }
    
    state++;
}

if (t++ == 120)
    t = 0;
