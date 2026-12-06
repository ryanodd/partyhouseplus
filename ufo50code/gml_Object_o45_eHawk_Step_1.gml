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
