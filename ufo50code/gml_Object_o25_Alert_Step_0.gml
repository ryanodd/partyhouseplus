if (!instance_exists(target))
{
    instance_destroy();
}
else if (target != -1)
{
    if (target.object_index == o25_AntBlackQueen || target.object_index == o25_AntRedQueen)
    {
        x = target.x;
        y = target.y - 24;
    }
    else
    {
        x = target.x;
        y = target.y - 16;
    }
}
