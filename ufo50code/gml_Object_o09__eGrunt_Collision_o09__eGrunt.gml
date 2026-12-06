if (animState == UnknownEnum.Value_19 && speed > 0 && scr09_CheckYAxis(y, other.y))
{
    if (speed > 0 && scr09_CanBeThrown(other.id))
    {
        scr09_HitSound(0);
        
        with (other)
            event_user(5);
        
        if (faceLeft)
        {
            with (other)
                scr09_ThrowChar(3, -2, 4, false);
        }
        else
        {
            with (other)
                scr09_ThrowChar(3, 2, 4, false);
        }
    }
}
else if ((type == ENEMY_OGRE || type == ENEMY_SMECK || type == ENEMY_MEGA) && animState == UnknownEnum.Value_8 && scr09_CheckYAxis(y, other.y))
{
    if (z < 32 && zVel < 0 && scr09_CanBeThrown(other.id))
    {
        scr09_HitSound(0);
        
        with (other)
            event_user(5);
        
        if (faceLeft)
        {
            with (other)
                scr09_ThrowChar(6, -2, 4, false);
        }
        else
        {
            with (other)
                scr09_ThrowChar(6, 2, 4, false);
        }
    }
}
else if (animState == UnknownEnum.Value_15 && abs(hspeed) >= 2 && scr09_CheckYAxis(y, other.y))
{
    if (scr09_CanBeThrown(other.id))
    {
        if (other.sprite_index == s09_eGruntEat)
        {
            with (other)
                event_user(1);
        }
        
        if (abs(hspeed) < 3)
        {
            if (!other.grabbed && other.stunCount == 0 && other.animState != UnknownEnum.Value_19)
            {
                scr09_HitSound(0);
                
                with (other)
                {
                    speed = 0;
                    z = 0;
                    zVel = 0;
                    image_index = 0;
                    image_speed = 0.5;
                    scr09_SetAnim(UnknownEnum.Value_13, 13, 14, 5);
                    stunCount = 40;
                }
            }
        }
        else
        {
            scr09_HitSound(0);
            
            if (o09__Game.hitStopCount == 0)
            {
                o09__Game.hitStopCount = o09__Game.hitStopCountMax;
                scrFFrame(8);
            }
            
            with (other)
                event_user(5);
            
            if (hspeed < 0)
            {
                with (other)
                    scr09_ThrowChar(3, -2, 4, false);
            }
            else
            {
                with (other)
                    scr09_ThrowChar(3, 2, 4, false);
            }
        }
    }
}

enum UnknownEnum
{
    Value_8 = 8,
    Value_13 = 13,
    Value_15 = 15,
    Value_19 = 19
}
