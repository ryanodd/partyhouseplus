if (scr07_CheckEnemyFreeze(true, true, false))
    exit;

event_inherited();

if (place_meeting(x, y + hspd, o07_zDoor))
    event_user(0);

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
                if (o07_Player.x < x)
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
    
    if (x != xstart)
    {
        if (faceLeft)
            hspd = -2;
        else
            hspd = 2;
    }
}
