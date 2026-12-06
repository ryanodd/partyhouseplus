if (other.animState != UnknownEnum.Value_15 && other.hp > 0 && x < (camera_get_view_x(view_get_camera(0)) + 384))
{
    scr09_HitSound(1);
    instance_create(x + 64, other.y, o09_fxBlood);
    
    with (other)
    {
        hp -= 99;
        scr09_SetAnim(UnknownEnum.Value_15, 17, 17, -1);
        vspeed = 0;
        hspeed = 4;
        zVel = 4;
        
        if (hp <= 0)
        {
            floorCount = floorCountDead;
            alarm[11] = blinkTime;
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
