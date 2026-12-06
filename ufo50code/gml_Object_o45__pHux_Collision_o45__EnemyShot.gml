if (!invincible && z <= 8)
    event_user(0);

with (other.id)
{
    if (destroyOnImpact)
        instance_destroy();
}
