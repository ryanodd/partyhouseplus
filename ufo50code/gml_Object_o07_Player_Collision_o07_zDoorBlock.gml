if (place_meeting(x, y, o07_zDoorBlock))
{
    repeat (8)
    {
        if (place_meeting(x, y, o07_zDoorBlock))
            x -= sign((other.x + 16) - x);
        else
            break;
    }
}
