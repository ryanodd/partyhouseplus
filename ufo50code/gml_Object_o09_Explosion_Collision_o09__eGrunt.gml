if (other.animState != UnknownEnum.Value_15 && other.hp > 0 && other.z < 32 && other.x > camera_get_view_x(view_get_camera(0)))
{
    if (other.sprite_index == s09_eGruntEat || other.sprite_index == s09_eGruntSit || other.sprite_index == s09_eAxerSit)
    {
        with (other)
            event_user(1);
    }
    
    if (!other.planted)
    {
        with (other)
        {
            if (grabbed)
            {
                with (grabber)
                {
                    grabbee = -4;
                    grabbing = false;
                }
                
                grabbed = false;
                grabber = -4;
                image_yscale = 1;
            }
            
            if (hp < 1)
            {
                if (rand(1, 2) == 1)
                {
                    event_user(0);
                    
                    if (rand(1, 2) == 1)
                    {
                        obj = instance_create(x, y - 32, o09_iLeg);
                        obj.y = y + 16;
                        obj.z = 48;
                        obj.zVel = 2;
                        obj.zVel = rand(2, 3);
                        obj.hspeed = rand(1, 3) * randSpace(1);
                    }
                    
                    instance_destroy();
                }
            }
        }
        
        if (other.x > x && sprite_index != s09_Fire)
        {
            with (other)
                scr09_ThrowChar(3, 0, 4, true);
            
            other.hspeed = throwSpeed;
        }
        else
        {
            with (other)
                scr09_ThrowChar(3, 0, 4, true);
            
            other.hspeed = throwSpeed * -1;
        }
        
        with (other)
        {
            if (hspeed < 0)
                faceLeft = false;
            else
                faceLeft = true;
        }
    }
}

enum UnknownEnum
{
    Value_15 = 15
}
