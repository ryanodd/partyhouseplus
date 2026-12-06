for (var i = 0; i < 3; i++)
{
    if (instance_exists(door[i]))
    {
        with (door[i])
            instance_destroy();
    }
}
