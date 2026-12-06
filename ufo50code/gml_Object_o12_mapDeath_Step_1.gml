if (instance_exists(o12__Game))
{
    if (o12__Game.story >= 22)
    {
        instance_create(x, y, o12_mapDeathWarp);
        instance_destroy();
    }
}
