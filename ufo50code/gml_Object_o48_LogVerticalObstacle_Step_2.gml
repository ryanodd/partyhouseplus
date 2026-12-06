if (verify(o48_Spaceman))
{
    if (o48_Spaceman.shrunk && o48_Spaceman.x == (x + 8))
    {
        instance_create(x - 16, y, o48_LogVerticalSidewall);
        instance_create(x + 16, y, o48_LogVerticalSidewall);
        var newLog = instance_create(x, y, o48_LogVertical);
        newLog.invisible = invisible;
        newLog.image_index = image_index;
        instance_destroy();
    }
}
