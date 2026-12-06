event_inherited();

if (instance_exists(o26_BigBall) || x > (camera_get_view_x(view_get_camera(0)) + 384) || y > (camera_get_view_y(view_get_camera(0)) + 216) || o26__Game.state > 99)
{
    faceLeft = true;
    hspd = 0;
    hspeed = 0;
    alarm[1] = 120;
    exit;
}

if (canTurnCount > 0)
    canTurnCount -= 1;

player = instance_nearest(x, y, o26__Player);

if (instance_exists(player))
{
    if (player.ball != -4)
        active = true;
}

if (!active)
{
    hspd = 0;
    hspeed = 0;
    exit;
}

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
        if (instance_exists(player))
        {
            if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else
            {
                state = 1;
                vspd = -2;
                
                if (hops < 2)
                {
                    hops += 1;
                    
                    if (player.x < x)
                        hspd = -1;
                    else
                        hspd = 1;
                }
                else
                {
                    hops = 0;
                    
                    if (y > (camera_get_view_y(view_get_camera(0)) + 96))
                        vspd = -7;
                    else
                        vspd = -2;
                    
                    if (rand(1, 2) == 1)
                        hspd = -2;
                    else
                        hspd = 2;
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

if (instance_exists(player))
{
    if (player.x < x)
    {
        faceLeft = true;
        canTurnCount = 60;
    }
    else
    {
        faceLeft = false;
        canTurnCount = 60;
    }
}

if (thrownCount > 0)
    thrownCount -= 1;
