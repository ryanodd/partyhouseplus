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

if (sprite_index == s26_eHockey)
{
    obj = instance_place(x + hspd, y, o26_eHockey);
    
    if (instance_place(x + hspd, y, o26__Wall))
    {
        hspd = 0;
        sprite_index = s26_eHockeyTurn;
        image_speed = 0.2;
    }
    else if (verify(obj))
    {
        hspd = 0;
        sprite_index = s26_eHockeyTurn;
        image_speed = 0.2;
        
        with (obj)
        {
            if (instance_place(x + hspd, y, o26_eHockey))
            {
                hspd = 0;
                sprite_index = s26_eHockeyTurn;
                image_speed = 0.2;
            }
        }
    }
    else if (instance_place(x + (hspd * 16), y, o26_SoccerBall) && collideWithBall)
    {
        hspd = 0;
        sprite_index = s26_eHockeyTurn;
        image_speed = 0.2;
    }
}

if (o26__Game.state == 0)
{
    if (shootCount > 0)
    {
        shootCount -= 1;
    }
    else if (sprite_index == s26_eHockey)
    {
        state = 1;
        hspd = 0;
        sprite_index = s26_eHockeyHit;
        alarm[0] = 20;
        
        with (o26_eHockey)
        {
            if (shootCount < 100)
                shootCount = 100 + (x % 100) + (y % 50);
        }
        
        shootCount = 500 + (x % 100) + (y % 50);
    }
}

hspeed = hspd;
