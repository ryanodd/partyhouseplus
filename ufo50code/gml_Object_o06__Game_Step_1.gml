if (!instance_exists(o06_zPlayer))
{
    if (golfX == 24 && golfY == 24)
    {
        with (o06_StartMarker)
        {
            other.golfX = x;
            other.golfY = y;
        }
    }
    
    with (instance_create(golfX, golfY, o06_zPlayer))
    {
        z = other.golfZ;
        global.g06_inactive_time = 50;
        miscCount = 50;
        state = UnknownEnum.Value_7;
    }
}

if (global.g06_inactive_time > -1)
    global.g06_inactive_time--;

enum UnknownEnum
{
    Value_7 = 7
}
