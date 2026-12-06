if (type == 0)
{
    if (o27__Game.state != -99)
    {
        obj = instance_create(x + 8, y + 8, o27_Points);
        obj.val = val;
        o27__Game.myScore += val;
    }
}
else
{
    instance_create(x, y, o27__Enemy);
}

instance_destroy();
