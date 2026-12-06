with (block)
    instance_destroy();

if (contains == 11)
{
    instance_create(x, y, o09__iMolotovPickup);
}
else if (contains == 20)
{
    instance_create(x, y, o09_iFood);
}
else if (contains == 21)
{
    obj = instance_create(x, y, o09_iFood);
    obj.subtype = 1;
    obj.value = 40;
}
else if (contains == 22)
{
    obj = instance_create(x, y, o09_iFood);
    obj.subtype = 2;
    obj.value = 60;
}
else if (contains == 23)
{
    obj = instance_create(x, y, o09_iFood);
    obj.subtype = 3;
    obj.value = 100;
}
else if (contains == 31)
{
    obj = instance_create(x, y, o09_iCash);
    obj.subtype = 1;
    obj.value = 5;
}
else
{
    instance_create(x, y, o09_iCash);
}
