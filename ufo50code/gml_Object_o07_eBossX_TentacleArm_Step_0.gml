image_speed = 0.2;

if (electric)
{
    with (o07_Player)
    {
        if (invincibility == 0)
        {
            if (place_meeting(x, y + 1, other.id) || place_meeting(x, y - 1, other.id))
            {
                damageReceived = 15;
                event_user(14);
                damageReceived = 5;
            }
        }
    }
}
