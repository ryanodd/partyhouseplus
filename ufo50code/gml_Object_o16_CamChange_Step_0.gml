if (nudge)
{
    if (!place_meeting(x + 100000, y, oPlayer))
    {
        x += 100000;
        nudge = false;
    }
}
