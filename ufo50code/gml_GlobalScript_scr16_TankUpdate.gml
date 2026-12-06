function scr16_TankUpdate()
{
    if (!instance_exists(tank))
        exit;
    
    var iPrev = tank.image_index;
    
    if (moveStep == 1)
    {
        if ((dir % 90) == 0)
            tank.dir = dir;
        
        if ((tank.dir % 90) == 0)
        {
            tank.x = x + 8;
            tank.y = y + 8;
            
            if (dirPrev != dir)
            {
                if (moveDir == 1)
                {
                    if ((dirPrev % 90) != 0)
                    {
                        if (dir != 0)
                        {
                            if (dir > dirPrev)
                                tank.image_index = 5;
                            else
                                tank.image_index = 7;
                        }
                        else if (dirPrev == 45)
                        {
                            tank.image_index = 7;
                        }
                        else
                        {
                            tank.image_index = 5;
                        }
                    }
                    else if (dirPrev != 0)
                    {
                        if (dir > dirPrev)
                            tank.image_index = 4;
                        else
                            tank.image_index = 6;
                    }
                    else if (dir == 45)
                    {
                        tank.image_index = 4;
                    }
                    else
                    {
                        tank.image_index = 6;
                    }
                }
                else if ((dirPrev % 90) != 0)
                {
                    if (dir != 0)
                    {
                        if (dir > dirPrev)
                            tank.image_index = 6;
                        else
                            tank.image_index = 4;
                    }
                    else if (dirPrev == 45)
                    {
                        tank.image_index = 4;
                    }
                    else
                    {
                        tank.image_index = 6;
                    }
                }
                else if (dirPrev != 0)
                {
                    if (dir > dirPrev)
                        tank.image_index = 7;
                    else
                        tank.image_index = 5;
                }
                else if (dir == 45)
                {
                    tank.image_index = 7;
                }
                else
                {
                    tank.image_index = 5;
                }
            }
            else
            {
                tank.image_index = 1;
            }
        }
        else
        {
            tank.x = round(x + 8 + lengthdir_x(4, dir));
            tank.y = round(y + 8 + lengthdir_y(4, dir));
            tank.image_index = 3;
        }
    }
    else
    {
        if ((dir % 90) == 0)
        {
            tank.x = x + 8;
            tank.y = y + 8;
            tank.image_index = 0;
        }
        else
        {
            tank.x = round(x + 8 + lengthdir_x(4, dir));
            tank.y = round(y + 8 + lengthdir_y(4, dir));
            tank.image_index = 2;
        }
        
        tank.dir = dir;
    }
    
    if (x == xPrev && y == yPrev)
    {
        tank.image_index = iPrev;
        moveStep = 0;
    }
}
