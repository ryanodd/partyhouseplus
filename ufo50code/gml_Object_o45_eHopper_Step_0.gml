if (instance_exists(oTextBox) || o45__Game.state == -99)
{
    speed = 0;
    hspd = 0;
    exit;
}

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

if (stunned)
{
    if (hp <= 0)
    {
        instance_create(x, y, oFX_ExplosionBig);
        instance_destroy();
    }
    else
    {
        vspd = approach(vspd, S_MAX_V, S_GRAVITY);
        
        if (on_ground && hp > 0)
        {
            stunned = false;
            hspd = 0;
        }
    }
    
    exit;
}

if (on_ground)
{
    if (state == 0)
    {
        hspd = 0;
        
        if (instance_exists(o45__pAsimov))
        {
            if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else if (distance_to_point(o45__pAsimov.x, o45__pAsimov.y) < 128)
            {
                if (o45__pAsimov.x < x)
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
}
