function scr50_SoldierAttack(arg0, arg1)
{
    var victim = arg0;
    var victimType = arg1;
    
    if (!instance_exists(victim))
        exit;
    
    with (o50_Game)
        scrSfx(soundSoldierAttack, 40, false, false);
    
    if (x <= victim.x)
        faceDirection = 1;
    else
        faceDirection = -1;
    
    var slash = scrFX(s50_Slash, 1/3, x + (4 * faceDirection), y);
    
    with (slash)
        image_xscale = other.faceDirection;
    
    attackTimer = 16;
    var d = scrIRandomRange(damageMin, damageMax);
    
    if (victim.height > height)
        d = damageMin;
    
    with (victim)
    {
        if (flightY <= -8)
        {
            other.avoidFlying = true;
            other.goal = -4;
        }
        else
        {
            hp -= d;
            
            if (armor > 0)
            {
                armor -= d;
                hurtArmorTimer = 24;
            }
            
            scrFlickerInit(id);
            hurtTimer = 24;
            
            with (o50_Game)
                stalemateTimer = 0;
            
            with (o50_Game)
                surpriseAttack = false;
        }
        
        if (victimType == 0)
        {
            if (attackStyle == MELEE)
            {
                if (orders == ORDER_ATTACK || orders == ORDER_HOLD)
                {
                    var engaged = false;
                    
                    if (instance_exists(goal))
                    {
                        if (abs(goal.x - x) <= rangeMax && abs(goal.y - y) <= rangeVert)
                            engaged = true;
                    }
                    
                    if (!engaged)
                    {
                        goal = other.id;
                        
                        if (other.x >= x)
                            faceDirection = 1;
                        else
                            faceDirection = -1;
                    }
                }
            }
        }
    }
}
