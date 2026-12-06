if (active)
{
    if (instance_number(oEnemy) == 0)
    {
        var tr = instance_create(x, y, o40_Treasure);
        tr.conType = 1;
        tr.image_index = 1;
        instance_destroy();
    }
}
