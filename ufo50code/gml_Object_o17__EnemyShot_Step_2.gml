if (!extendedRange)
{
    if (x < 0 || x > 384 || y < 0 || y > 216)
        instance_destroy();
}
else if (x < -16 || x > 400 || y < -80 || y > 232)
{
    instance_destroy();
}
