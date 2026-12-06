if (rapidFire || instance_number(o08_mgPlayerShot) == 0)
{
    obj = instance_create(x, y, o08_mgPlayerShot);
    
    if (dir == DIR_DOWN)
    {
        obj.direction = 270;
        obj.y += 4;
    }
    else if (dir == DIR_LEFT)
    {
        obj.direction = 180;
        obj.x -= 4;
    }
    else if (dir == DIR_RIGHT)
    {
        obj.direction = 0;
        obj.x += 4;
    }
    else
    {
        obj.direction = 90;
        obj.y -= 4;
    }
    
    if (rapidFire)
    {
        with (obj)
        {
            speedMax = 2;
            speed = speedMax;
        }
    }
    else
    {
        with (obj)
        {
            speedMax = 1;
            speed = speedMax;
        }
    }
}
