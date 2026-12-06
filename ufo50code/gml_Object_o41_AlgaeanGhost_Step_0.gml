event_inherited();

if (verify(o41_Mini))
{
    if (distance_to_object(o41_Mini) < 32)
    {
        flashing = true;
    }
    else
    {
        visible = false;
        flashing = false;
    }
}

if (flashing)
    visible = !visible;
