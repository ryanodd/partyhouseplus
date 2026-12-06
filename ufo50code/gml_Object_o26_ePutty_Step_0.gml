event_inherited();

if (instance_exists(o26_BigBall) || x > (camera_get_view_x(view_get_camera(0)) + 384) || y > (camera_get_view_y(view_get_camera(0)) + 312))
{
    hspeed = 0;
    exit;
}

obj = instance_place(x, y, o26__FaceLeft);

if (instance_exists(obj))
{
    faceLeft = true;
    hspd = -hspdMax;
    
    with (obj)
        instance_destroy();
}

if (state == 0)
{
    if (hspd > 0)
    {
        if (!instance_place(x + 20, y + 1, o26_Plat))
        {
            hspd = -hspdMax;
            faceLeft = true;
        }
    }
    else if (hspd < 0)
    {
        if (!instance_place(x - 20, y + 1, o26_Plat))
        {
            hspd = hspdMax;
            faceLeft = false;
        }
    }
    
    if (instance_place(x + hspd, y, o26__Wall))
    {
        if (hspd > 0)
        {
            hspd = -hspdMax;
            faceLeft = true;
        }
        else if (hspd < 0)
        {
            hspd = hspdMax;
            faceLeft = false;
        }
    }
    else if (instance_place(x + hspd, y, o26_SoccerBall) && collideWithBall)
    {
        if (hspd > 0)
        {
            hspd = -hspdMax;
            faceLeft = true;
        }
        else if (hspd < 0)
        {
            hspd = hspdMax;
            faceLeft = false;
        }
    }
    
    if (o26__Game.state == 0)
    {
        if (shootCount > 0)
        {
            shootCount -= 1;
        }
        else
        {
            state = 1;
            hspd = 0;
            sprite_index = s26_ePuttyThrow;
            alarm[0] = 20;
            
            if (faceLeft && collision_point(x - 16, y, o26__Wall, false, true))
                faceLeft = false;
            
            if (!faceLeft && collision_point(x + 16, y, o26__Wall, false, true))
                faceLeft = true;
            
            with (o26_ePutty)
            {
                if (shootCount < 100)
                    shootCount = 100 + (x % 100) + (y % 50);
            }
            
            shootCount = 500 + (x % 100) + (y % 50);
        }
    }
}
else if (state == 1)
{
}

if (o26__Game.state == 0)
    hspeed = hspd;
else
    hspeed = 0;
