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
            if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else if (distance_to_point(o01__Player.x, o01__Player.y) < 128)
            {
                if (scrOnScreenEx(0))
                    scrSfx(sfx_kneel00, 10);
                
                if (o01__Player.x < x)
                    faceLeft = true;
                else
                    faceLeft = false;
                
                state = 1;
                moveCount = 30;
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
            if (scrOnScreenEx(0))
                scrSfx(sfx_jump04, 21);
            
            state = 2;
            moveCount = 30;
            vspd = -1 * rand(3, 6);
            
            if (faceLeft)
            {
                hspd = -2;
                var obj = instance_create(x - 8, y + 8, o01_Enemy2);
                obj.faceLeft = true;
                obj.direction = 180;
            }
            else
            {
                hspd = 2;
                var obj = instance_create(x + 24, y + 8, o01_Enemy2);
            }
        }
    }
    else if (state == 2)
    {
        hspd = 0;
        
        if (moveCount > 0)
        {
            moveCount -= 1;
        }
        else
        {
            state = 0;
            moveCount = 30;
        }
    }
}
else
{
    vspd = approach(vspd, S_MAX_V, S_GRAVITY);
    
    if (faceLeft)
        hspd = -2;
    else
        hspd = 2;
}
