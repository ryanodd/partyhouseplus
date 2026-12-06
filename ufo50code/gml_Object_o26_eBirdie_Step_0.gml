event_inherited();

if (instance_exists(o26_BigBall) || x > (camera_get_view_x(view_get_camera(0)) + 384) || y > (camera_get_view_y(view_get_camera(0)) + 216))
    exit;

if (sprite_index == s26_eBirdie)
{
    obj = instance_place(x + hspd, y, o26_eBirdie);
    
    if (instance_place(x + hspd, y, o26__Wall))
    {
        hspd = 0;
        sprite_index = s26_eBirdieTurn;
        image_speed = 0.2;
    }
    else if (verify(obj))
    {
        hspd = 0;
        sprite_index = s26_eBirdieTurn;
        image_speed = 0.2;
        
        with (obj)
        {
            if (instance_place(x + hspd, y, o26_eBirdie))
            {
                hspd = 0;
                sprite_index = s26_eBirdieTurn;
                image_speed = 0.2;
            }
        }
    }
    else if (instance_place(x + hspd, y, o26_SoccerBall) && collideWithBall)
    {
        hspd = 0;
        sprite_index = s26_eBirdieTurn;
        image_speed = 0.2;
    }
}

x += hspd;
