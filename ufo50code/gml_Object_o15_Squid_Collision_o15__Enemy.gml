if (other.jumpBlastInstantDeath)
{
    with (other)
        instance_destroy();
}
else
{
    other.hp -= 99;
}
