for (i = 0; i < 3; i++)
    instance_create(x + randSpace(16), (y - 16) + randSpace(16), o09_fxTrash);

obj = instance_create(x, y, o09_iTrashCan);

if (moveLeft)
{
    obj.x -= 8;
    obj.hspeed = -2;
}
else
{
    obj.x += 8;
    obj.hspeed = 2;
}

obj.zVel = 4;
instance_destroy();
