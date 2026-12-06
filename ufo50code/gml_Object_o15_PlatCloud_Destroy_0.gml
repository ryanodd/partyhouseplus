for (i = 0; i < 5; i++)
{
    obj = instance_create(x + 8, y + 8, o15_CloudPuff);
    obj.direction = rand(1, 360);
    obj.speed = rand(1, 10) / 10;
}
