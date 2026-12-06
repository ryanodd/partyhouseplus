event_inherited();

if (on_ground)
{
    var accel = S_RUN_ACCEL;
    var fric = S_RUN_FRIC;
}
else
{
    var accel = S_AIR_ACCEL;
    var fric = S_AIR_FRIC;
}

if (on_ground)
{
    if (state == 0)
    {
        if (moveCount > 0)
        {
            moveCount -= 1;
        }
        else
        {
            state = 1;
            vspd = -1 * scrIRandomRange(1, 3);
            
            if (instance_exists(o01__Player))
            {
                if (point_distance(x, y, o01__Player.x, o01__Player.y) < 128)
                {
                    if (o01__Player.x < x)
                        hspd = -1;
                    else
                        hspd = 1;
                    
                    if (scrIRandomRange(1, 6) == 1)
                        hspd *= -1;
                }
            }
        }
    }
    else if (state == 1)
    {
        hspd = 0;
        state = 0;
        moveCount = 2;
    }
}
else
{
    vspd = approach(vspd, S_MAX_V, S_GRAVITY);
}

if (thrownCount > 0)
    thrownCount -= 1;
