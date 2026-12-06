event_inherited();

if (instance_exists(o26_BigBall) || x > (camera_get_view_x(view_get_camera(0)) + 384) || y > (camera_get_view_y(view_get_camera(0)) + 312))
{
    hspeed = 0;
    exit;
}

var obj = instance_place(x, y, o26__FaceLeft);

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
            shootCount--;
        }
        else
        {
            faceLeftPrevious = faceLeft;
            
            if (verify(player))
            {
                if (player.x < x)
                    faceLeft = true;
                else
                    faceLeft = false;
            }
            
            hspd = 0;
            alarm[0] = 20;
            sprite_index = s26_eTennieServe;
            image_index = 0;
            image_speed = 0.2;
            
            with (o26_eTennie)
            {
                if (shootCount < 100)
                    shootCount = 100 + (x % 100) + (y % 50);
            }
            
            shootCount = 500 + (x % 100) + (y % 50);
            state = 1;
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
