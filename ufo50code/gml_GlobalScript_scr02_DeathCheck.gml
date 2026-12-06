function scr02_DeathCheck()
{
    if (instance_number(o02_ExplosionKamikaze) > 0)
        return false;
    
    with (o02___Unit)
    {
        if (hp <= 0)
        {
            _unitDied = true;
            dead = true;
            var dyingUnit = instance_create(x, y, o02_UnitDying);
            
            with (dyingUnit)
                team = other.team;
            
            instance_destroy();
            
            for (var i = 0; i < array_length(hitBy); i++)
            {
                with (hitBy[i])
                {
                    if (hp > 0 && !promoted)
                    {
                        promoted = true;
                        
                        with (o02_Game)
                            heroCounter[other.team]++;
                        
                        oldHP = hp;
                    }
                }
            }
            
            hitBy = array_create(0);
            
            if (type != RED_KAMIKAZE && type != BLUE_KAMIKAZE)
            {
                with (o02_Game)
                    scrSfx(soundUnitDie, 50);
            }
            else
            {
                with (o02_Game)
                    scrSfx(soundExplode, 80);
                
                if (team == RED)
                {
                    var _exp = instance_create(x, y, o02_ExplosionKamikaze);
                    
                    if (promoted)
                    {
                        with (_exp)
                            damage *= 2;
                    }
                    
                    _exp = instance_create(x, y + 32, o02_ExplosionKamikaze);
                    
                    if (promoted)
                    {
                        with (_exp)
                            damage *= 2;
                    }
                    
                    _exp = instance_create(x, y - 32, o02_ExplosionKamikaze);
                    
                    if (promoted)
                    {
                        with (_exp)
                            damage *= 2;
                    }
                    
                    _exp = instance_create(x + 32, y, o02_ExplosionKamikaze);
                    
                    if (promoted)
                    {
                        with (_exp)
                            damage *= 2;
                    }
                    
                    _exp = instance_create(x + 32, y + 32, o02_ExplosionKamikaze);
                    
                    if (promoted)
                    {
                        with (_exp)
                            damage *= 2;
                    }
                    
                    _exp = instance_create(x + 32, y - 32, o02_ExplosionKamikaze);
                    
                    if (promoted)
                    {
                        with (_exp)
                            damage *= 2;
                    }
                }
                
                if (team == BLUE)
                {
                    var _exp = instance_create(x, y, o02_ExplosionKamikaze);
                    
                    if (promoted)
                    {
                        with (_exp)
                            damage *= 2;
                    }
                    
                    _exp = instance_create(x, y + 32, o02_ExplosionKamikaze);
                    
                    if (promoted)
                    {
                        with (_exp)
                            damage *= 2;
                    }
                    
                    _exp = instance_create(x, y - 32, o02_ExplosionKamikaze);
                    
                    if (promoted)
                    {
                        with (_exp)
                            damage *= 2;
                    }
                    
                    _exp = instance_create(x - 32, y, o02_ExplosionKamikaze);
                    
                    if (promoted)
                    {
                        with (_exp)
                            damage *= 2;
                    }
                    
                    _exp = instance_create(x - 32, y + 32, o02_ExplosionKamikaze);
                    
                    if (promoted)
                    {
                        with (_exp)
                            damage *= 2;
                    }
                    
                    _exp = instance_create(x - 32, y - 32, o02_ExplosionKamikaze);
                    
                    if (promoted)
                    {
                        with (_exp)
                            damage *= 2;
                    }
                }
            }
        }
        else if (type == RED_SHIELDMEN || type == BLUE_SHIELDMEN)
        {
            if (hp <= 3)
                damage = 1;
        }
    }
    
    if (instance_number(o02_ExplosionKamikaze) > 0)
        return false;
    else
        return true;
}
