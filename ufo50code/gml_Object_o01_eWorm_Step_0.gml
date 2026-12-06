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
        if (instance_exists(o01__Player))
        {
            if (distance_to_point(o01__Player.x, o01__Player.y) < 128)
            {
                if (moveCount > 0)
                {
                    moveCount -= 1;
                }
                else
                {
                    if (scrOnScreenEx(0))
                        scrSfx(sfx_jump02, 10, false, false);
                    
                    state = 1;
                    vspd = -1 * rand(1, 2);
                    
                    if (distance_to_point(o01__Player.x, o01__Player.y) < 80)
                    {
                        if (o01__Player.x < x)
                            hspd = -1;
                        else
                            hspd = 1;
                    }
                    else
                    {
                        vspd = -1 * rand(2, 3);
                        
                        if (rand(1, 2) == 1)
                            hspd = -1;
                        else
                            hspd = 1;
                    }
                }
            }
        }
    }
    else if (state == 1)
    {
        hspd = 0;
        state = 0;
        moveCount = 30;
    }
}
else
{
    vspd = approach(vspd, S_MAX_V, S_GRAVITY);
}

if (thrownCount > 0)
    thrownCount -= 1;
