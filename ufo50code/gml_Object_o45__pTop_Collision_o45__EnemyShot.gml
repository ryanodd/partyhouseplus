if (invincibility == 0)
{
    instance_create(x, y, oFX_Pow);
    event_user(15);
}

with (other.id)
    instance_destroy();
