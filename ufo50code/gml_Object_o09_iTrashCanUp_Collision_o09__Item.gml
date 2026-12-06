if (other.z > 0 && other.z < 32 && abs(other.hspeed) >= 3 && scr09_CheckYAxis(y, other.y) && x < (camera_get_view_x(view_get_camera(0)) + 384 + 16))
{
    if (metal)
        scr09_HitSound(2);
    else
        scr09_HitSound(3);
    
    scr09_CreatePow(other.x, other.y);
    
    if (other.x < x)
    {
        moveLeft = false;
        other.hspeed = -2;
    }
    else
    {
        moveLeft = true;
        other.hspeed = 2;
    }
    
    with (other)
    {
        hp -= 1;
        
        if (hp <= 0)
        {
            floorCount = floorCountDead;
            alarm[11] = blinkTime;
        }
        
        grav = 0.25;
    }
    
    event_user(0);
}
