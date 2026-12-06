if (type == 0 && !activated)
{
    var obj = instance_create(x + 16, y, o07__iCode);
    obj.type = 1;
    obj = instance_create(x + 32, y, o07__iCode);
    obj.type = 2;
    obj = instance_create(x + 48, y, o07__iCode);
    obj.type = 3;
    activated = true;
}

y = ystart + lengthdir_y(6, aliveTime);
aliveTime += 5;
