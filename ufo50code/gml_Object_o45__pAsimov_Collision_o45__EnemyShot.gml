if (o45__Game.hp <= 0)
    exit;

if (invincibility == 0)
{
    damageFor = 1;
    event_user(15);
}

with (other.id)
{
    if (destroyOnImpact)
        instance_destroy();
}
