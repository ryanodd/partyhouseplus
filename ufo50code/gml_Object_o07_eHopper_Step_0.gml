if (scr07_CheckEnemyFreeze(true, true, false))
    exit;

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
        if (instance_exists(o07_Player))
        {
            if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else if (distance_to_point(o07_Player.x, o07_Player.y) < 128 || hp < maxHP)
            {
                faceLeft = o07_Player.x < x;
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
            if (scrOnScreenEx(16))
            {
                with (o07__Game)
                    scrSfx(soundHopperJump, 40, false, false);
            }
            
            state = 2;
            moveCount = 30;
            vspd = -1 * rand(3, 6);
            
            if (faceLeft)
                hspd = -2;
            else
                hspd = 2;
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
