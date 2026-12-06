event_inherited();

if (instance_place(x, y, oBlockPar))
{
    instance_destroy();
    exit;
}

if (t++ >= 300)
{
    instance_destroy();
    exit;
}
