if (verify(o48_Spaceman))
{
    if (!o48_Spaceman.shrunk || o48_Spaceman.x != (x + 8))
    {
        var newLog = instance_create(x, y, o48_LogVerticalObstacle);
        newLog.invisible = invisible;
        newLog.image_index = image_index;
        
        with (o48_LogVerticalSidewall)
            instance_destroy();
        
        instance_destroy();
    }
}
