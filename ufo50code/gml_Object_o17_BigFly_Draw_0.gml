with (o17_FlySurround)
{
    if (y <= (other.y + 2))
        event_inherited();
}

event_inherited();

with (o17_FlySurround)
{
    if (y > (other.y + 2))
        event_inherited();
}
