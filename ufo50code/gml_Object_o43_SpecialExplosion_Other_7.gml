if (spawnItem != -1 && !position_meeting(x, y, oJTopDown_Wall))
{
    var item = instance_create(x, y, spawnItem);
    item.inAir = true;
    item.deltaZ = 2;
    item.zHeight = 6;
}

instance_destroy();
