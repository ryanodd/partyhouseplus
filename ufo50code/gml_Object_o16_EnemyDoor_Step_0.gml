if (!init)
{
    e = instance_create(xx, yy, enemy);
    init = true;
}
else if (!instance_exists(e))
{
    instance_destroy();
}
