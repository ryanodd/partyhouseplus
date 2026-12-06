with (other)
{
    speed = 0;
    n = rand(1, 360);
    obj = instance_create(x, y, o26_StarRotate);
    obj.speed = 4;
    obj.direction = n;
    n += 90;
    obj = instance_create(x, y, o26_StarRotate);
    obj.speed = 4;
    obj.direction = n;
    n += 90;
    obj = instance_create(x, y, o26_StarRotate);
    obj.speed = 4;
    obj.direction = n;
    n += 90;
    obj = instance_create(x, y, o26_StarRotate);
    obj.speed = 4;
    obj.direction = n;
    x = origX;
    y = scrChoose(728, 776, 824);
    instance_create(x, y, oFX_CloudPuff);
}
