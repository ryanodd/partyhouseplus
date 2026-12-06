event_inherited();

if (instance_exists(oTextBox))
{
    speed = 0;
    exit;
}

if (invincibility > 0)
{
    if (speed > 0)
        speed -= 0.2;
    
    state = 0;
    moveCount = 20;
}
else if (state == 0)
{
    if (speed > 0)
        speed -= 0.2;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        n = rand(1, 2);
        
        if (n == 1)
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
        else if (oPlayer.x < x)
        {
            direction = 180;
            dir = 2;
        }
        else
        {
            direction = 0;
            dir = 3;
        }
        
        state = 1;
        moveCount = 80;
    }
}
else if (state == 1)
{
    speed = 1;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        speed = 0;
        state = 0;
        moveCount = 40;
    }
}

if (instance_place(x + hspeed, y, obj_floor) || instance_place(x + hspeed, y, o37__Water))
    speed = 0;

if (instance_place(x, y + vspeed, obj_floor) || instance_place(x, y + vspeed, o37__Water))
    speed = 0;
