if (mode == -1)
{
    var obj = instance_place(x, y, o45__Patrol);
    
    if (instance_exists(obj))
    {
        if (obj.type == 0)
        {
            dir = obj.dir;
            direction = dir * 90;
            mode = 0;
        }
        else if (obj.type == 2)
        {
            dir = obj.dir;
            direction = dir * 90;
            mode = 0;
        }
        else if (obj.type == 3)
        {
            dir = obj.dir;
            direction = dir * 90;
            mode = 8;
            moveCount = 60;
            speed = 0;
            state = 0;
            image_speed = 0.2;
            alarm[1] = spotTime;
        }
    }
}
else if (instance_exists(o45__pTop) && hp > 0 && sleepCount == 0)
{
    if (distance_to_point(o45__pTop.x, o45__pTop.y) < 32 && o45__pTop.walkSpeed > 1 && o45__pTop.currSpeed > 0)
    {
        if (mode == 0 || (mode == 11 && moveCount <= 0))
        {
            pursuePointX = o45__pTop.x;
            pursuePointY = o45__pTop.y;
            mode = 8;
            moveCount = 60;
            speed = 0;
            state = 0;
            image_speed = 0.2;
            alarm[1] = spotTime;
        }
    }
}

hprev = hp;
