if (createCount > 0)
{
    createCount -= 1;
}
else if (instance_exists(o01__Player))
{
    if (point_distance(x, y, o01__Player.x, o01__Player.y) < 128 && instance_number(o01_eWorm) < 24 && !instance_place(x, y, obj_floor))
    {
        obj = instance_create(x, y, o01_eWorm);
        obj.alarm[0] = 480;
        createCount = createCountMax;
    }
}
