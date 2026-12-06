if (block != -1)
{
    if (instance_exists(block))
    {
        with (block)
            instance_destroy();
    }
}
