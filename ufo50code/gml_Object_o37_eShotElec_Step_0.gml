if (instance_exists(oTextBox))
    instance_destroy();

if (!instance_exists(oPlayer))
    instance_destroy();

if (x < o37_Game.areaX || y < o37_Game.areaY || x > (o37_Game.areaX + o37_Game.areaWidth) || y > (o37_Game.areaY + o37_Game.areaHeight))
    instance_destroy();

if (state == 0)
{
    n = rand(1, 2);
    
    if (n == 1)
    {
        var ty = 2;
        
        if (oPlayer.y < y)
        {
            direction = 90;
            dir = 0;
            ty = ty * -1;
        }
        else
        {
            direction = 270;
            dir = 1;
        }
        
        if (instance_place(x, y + ty, obj_floor) || instance_place(x, y + ty, o37__Water) || instance_place(x, y + ty, o37__Slope))
        {
            if (oPlayer.x < x)
            {
                direction = 180;
                dir = 2;
            }
            else
            {
                direction = 0;
                dir = 3;
            }
        }
    }
    
    if (n > 1)
    {
        var tx = moveSpeed;
        
        if (oPlayer.x < x)
        {
            direction = 180;
            dir = 2;
            tx = tx * -1;
        }
        else
        {
            direction = 0;
            dir = 3;
        }
        
        if (instance_place(x + tx, y, obj_floor) || instance_place(x + tx, y, o37__Water) || instance_place(x + tx, y, o37__Slope))
        {
            if (oPlayer.y < y)
            {
                direction = 90;
                dir = 0;
            }
            else
            {
                direction = 270;
                dir = 1;
            }
        }
    }
    
    state = 1;
    moveCount = 20;
}
else if (state == 1)
{
    speed = moveSpeed;
    
    if (moveCount > 0)
        moveCount -= 1;
    else
        state = 0;
}
