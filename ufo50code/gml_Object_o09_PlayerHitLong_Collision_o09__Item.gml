if (other.hittable && instance_exists(ownerID))
{
    if (ownerID.sprite_index == s09_pCat && (ownerID.animState == UnknownEnum.Value_8 || ownerID.animState == UnknownEnum.Value_20))
    {
        with (ownerID)
            jumpAgainCount = jumpAgainCountMax;
    }
    
    if (other.z > 0)
    {
        hit = false;
        
        if (instance_exists(ownerID))
        {
            if (other.x < ownerID.x && other.hspeed > 0)
                hit = true;
            
            if (other.x > ownerID.x && other.hspeed < 0)
                hit = true;
            
            if (hit)
            {
                scr09_HitSound(4);
                scr09_CreatePow(other.x, other.y - other.z);
                
                if (ownerID.faceLeft)
                {
                    if (other.sprite_index == s09_iKnifeThrow)
                        other.hspeed = -1 * abs(other.hspeed);
                    else
                        other.hspeed = -2 - force;
                }
                else if (other.sprite_index == s09_iKnifeThrow)
                {
                    other.hspeed = abs(other.hspeed);
                }
                else
                {
                    other.hspeed = 2 + force;
                }
                
                if (other.zVel < 0)
                    other.zVel += (2 + force);
                
                other.thrower = ownerID;
                
                with (other)
                {
                    if (sprite_index == s09_iInkBall)
                    {
                        alarm[11] = blinkTime;
                        alarm[10] = blinkTime * 5;
                        speed = ceil(speed / 2);
                        
                        if (hspeed > 0)
                            faceLeft = false;
                        else
                            faceLeft = true;
                    }
                }
            }
        }
    }
    else
    {
        scr09_HitSound(4);
        scr09_CreatePow(other.x, other.y - 16);
        
        if (instance_exists(ownerID))
        {
            if (ownerID.faceLeft)
            {
                other.x -= 8;
                other.hspeed = -3 - force;
            }
            else
            {
                other.x += 8;
                other.hspeed = 3 + force;
            }
            
            other.thrower = ownerID;
        }
        
        other.zVel = 4;
        other.spinning = true;
        instance_destroy();
    }
}

enum UnknownEnum
{
    Value_8 = 8,
    Value_20 = 20
}
