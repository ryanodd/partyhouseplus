if (t-- <= 0)
{
    instance_destroy();
    exit;
}

if (!scrOnScreenEx(0))
{
    instance_destroy();
    exit;
}
