if (other.animState != UnknownEnum.Value_15 && other.hp > 0 && x < (camera_get_view_x(view_get_camera(0)) + 384) && abs(y - other.y) < 32)
{
    scr09_HitSound(1);
    
    with (other)
    {
        hp -= 99;
        scr09_SetAnim(UnknownEnum.Value_15, 17, 17, -1);
        vspeed = 0;
        hspeed = 4;
        z = 4;
        zVel = 5;
        event_user(5);
        
        if (hp <= 0)
        {
            if (rand(1, 2) == 1)
            {
                if (rand(1, 2) == 1)
                {
                    obj = instance_create(x, y - 32, o09_iLeg);
                    obj.y = y + 16;
                    obj.z = 48;
                    obj.zVel = 2;
                    obj.zVel = rand(2, 3);
                    obj.hspeed = rand(1, 3) * randSpace(1);
                }
                
                event_user(0);
                instance_destroy();
            }
            else
            {
                floorCount = floorCountDead;
                alarm[11] = blinkTime;
            }
        }
        else
        {
            floorCount = floorCountHurt;
        }
    }
}

enum UnknownEnum
{
    Value_15 = 15
}
