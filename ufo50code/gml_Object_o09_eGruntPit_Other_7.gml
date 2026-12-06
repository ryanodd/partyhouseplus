obj = instance_create(x + 16, y, o09__eGrunt);

with (obj)
{
    scr09_SetAnim(UnknownEnum.Value_9, 19, 19, -1);
    moveCount = 30;
    state = 5;
}

instance_destroy();

enum UnknownEnum
{
    Value_9 = 9
}
