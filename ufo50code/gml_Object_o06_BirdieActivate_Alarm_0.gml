with (o06_BirdieActivate)
{
    if (place_meeting(x - 1, y, other.id) || place_meeting(x + 1, y, other.id) || place_meeting(x, y - 1, other.id) || place_meeting(x, y + 1, other.id))
        alarm[0] = other.activation_delay;
}

with (o06_Birdie)
{
    if (place_meeting(x, y, other.id))
        event_user(0);
}

with (o06_Eagle)
{
    if (place_meeting(x, y, other.id))
        event_user(0);
}

instance_destroy();
