function scr09_ShakeItems(arg0, arg1, arg2)
{
    o09__Game.shakeItemsX = arg0;
    o09__Game.shakeItemsY = arg1;
    o09__Game.shakeItemsDistance = arg2;
    
    with (o09__Item)
    {
        if (z == 0 && zVel == 0)
        {
            if (distance_to_point(o09__Game.shakeItemsX, o09__Game.shakeItemsY) <= o09__Game.shakeItemsDistance)
            {
                z = 1;
                zVel = 2;
            }
        }
    }
}
