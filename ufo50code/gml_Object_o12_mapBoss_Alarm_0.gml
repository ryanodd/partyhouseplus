if (o12__Game.area == 119)
{
    chest = instance_create(x, y, o12_mapChest);
    
    with (chest)
    {
        chestID = 117;
        item = "SCALE";
    }
}
else if (o12__Game.area == 129)
{
    instance_create(x, y, o12_mapWarp);
}
else if (o12__Game.area == 47)
{
    instance_create(x, y, o12_mapWarp);
}
else if (o12__Game.area == 135)
{
    instance_create(x, y + 16, obj_floor);
    instance_create(x + 16, y + 16, obj_floor);
    
    with (o12_mapDeath)
    {
        instance_create(x, y, o12_mapDeathWarp);
        instance_destroy();
    }
}

instance_destroy();
