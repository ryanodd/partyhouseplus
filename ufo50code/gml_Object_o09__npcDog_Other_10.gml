for (i = 0; i < 3; i++)
{
    obj = instance_create(x, y - 32, o09_Gore);
    obj.y = y + 16;
    obj.z = 48;
    obj.zVel = rand(2, 4);
    obj.hspeed = (rand(1, 2) / rand(1, 10)) * randSpace(1);
}
