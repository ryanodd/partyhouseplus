if (state == 0)
{
    speed = 0;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        obj = instance_place(x, y, o45__Patrol);
        
        if (instance_exists(obj))
        {
            if (obj.type == 0)
            {
                dir = obj.dir;
                direction = dir * 90;
                moveCount = 8;
                state = 1;
            }
            else if (obj.type == 1)
            {
                if (dir == 0)
                {
                    dir = 1;
                    direction = 90;
                }
                else if (dir == 1)
                {
                    dir = 2;
                    direction = 180;
                }
                else if (dir == 2)
                {
                    dir = 3;
                    direction = 270;
                }
                else
                {
                    dir = 0;
                    direction = 0;
                }
                
                moveCount = pauseTime;
            }
            else if (obj.type == 2)
            {
                dir = obj.dir;
                direction = dir * 90;
            }
        }
    }
}
else if (state == 1)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        x += lengthdir_x(16, dir * 90);
        y += lengthdir_y(16, dir * 90);
        obj = instance_place(x, y, o45__Patrol);
        
        if (instance_exists(obj))
        {
            if (((x % 16) == 0 && (y % 16) == 0) && obj.dir != dir)
            {
                state = 0;
                moveCount = pauseTime;
                speed = 0;
            }
            else
            {
                moveCount += 8;
            }
        }
        else
        {
            moveCount = 16;
        }
    }
}
