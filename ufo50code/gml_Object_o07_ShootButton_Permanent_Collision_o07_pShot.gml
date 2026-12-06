with (other.id)
{
    if (!phase)
    {
        instance_create(x, y, oFX_WhiteBall);
        instance_destroy();
    }
}

if (!on)
    event_user(0);
