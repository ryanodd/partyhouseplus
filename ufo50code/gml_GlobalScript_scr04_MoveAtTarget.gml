function scr04_MoveAtTarget(arg0, arg1, arg2, arg3)
{
    var tX = arg0;
    var tY = arg1;
    var spd = arg2;
    var canSwim = arg3;
    var _UP = 0;
    var _LEFT = 90;
    var _DOWN = 180;
    var _RIGHT = 270;
    var obst;
    
    if (canSwim)
        obst = o04__Wall;
    else
        obst = o04___Obstacle;
    
    if (moveTimer)
    {
        moveTimer -= spd;
        
        if (moveDirection == _UP)
        {
            image_angle = _UP;
            y -= spd;
        }
        
        if (moveDirection == _DOWN)
        {
            image_angle = _DOWN;
            y += spd;
        }
        
        if (moveDirection == _LEFT)
        {
            image_angle = _LEFT;
            x -= spd;
        }
        
        if (moveDirection == _RIGHT)
        {
            image_angle = _RIGHT;
            x += spd;
        }
    }
    else
    {
        moveTimer = 16;
        var diffX = tX - x;
        var diffY = tY - y;
        
        if (abs(diffX) == abs(diffY))
        {
            var n = scrIRandomRange(0, 1);
            
            if (n == 1)
                diffY += 1;
            else
                diffX += 1;
        }
        
        if (abs(diffX) >= abs(diffY))
        {
            if (diffX >= 0)
                moveDirection = _RIGHT;
            else
                moveDirection = _LEFT;
        }
        else if (diffY <= 0)
        {
            moveDirection = _UP;
        }
        else
        {
            moveDirection = _DOWN;
        }
        
        if (moveDirection == _UP)
        {
            if (collision_point(x, y - 16, obst, 0, 1))
            {
                var n = scrIRandomRange(0, 1);
                
                if (n == 1 && !collision_point(x - 16, y, obst, 0, 1))
                    moveDirection = _LEFT;
                else if (!collision_point(x + 16, y, obst, 0, 1))
                    moveDirection = _RIGHT;
                else
                    moveTimer = 0;
            }
        }
        else if (moveDirection == _DOWN)
        {
            if (collision_point(x, y + 16, obst, 0, 1))
            {
                var n = scrIRandomRange(0, 1);
                
                if (n == 1 && !collision_point(x - 16, y, obst, 0, 1))
                    moveDirection = _LEFT;
                else if (!collision_point(x + 16, y, obst, 0, 1))
                    moveDirection = _RIGHT;
                else
                    moveTimer = 0;
            }
        }
        else if (moveDirection == _LEFT)
        {
            if (collision_point(x - 16, y, obst, 0, 1))
            {
                var n = scrIRandomRange(0, 1);
                
                if (n == 1 && !collision_point(x, y - 16, obst, 0, 1))
                    moveDirection = _UP;
                else if (!collision_point(x, y + 16, obst, 0, 1))
                    moveDirection = _DOWN;
                else
                    moveTimer = 0;
            }
        }
        else if (moveDirection == _RIGHT)
        {
            if (collision_point(x + 15, y, obst, 0, 1))
            {
                var n = scrIRandomRange(0, 1);
                
                if (n == 1 && !collision_point(x, y - 16, obst, 0, 1))
                    moveDirection = _UP;
                else if (!collision_point(x, y + 16, obst, 0, 1))
                    moveDirection = _DOWN;
                else
                    moveTimer = 0;
            }
        }
    }
}
