if (collision_rectangle(x, y, x + 16, yy, oPlayer, 0, 1))
{
    if (instance_exists(o46_Mas))
    {
        o46_Mas.camMode = type;
        instance_destroy();
    }
}
