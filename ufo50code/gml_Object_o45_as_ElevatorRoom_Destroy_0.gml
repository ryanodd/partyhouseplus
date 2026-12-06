for (var i = 0; i < array_length(spawned_enemies); i++)
{
    if (instance_exists(spawned_enemies[i]))
        instance_destroy(spawned_enemies[i]);
}
