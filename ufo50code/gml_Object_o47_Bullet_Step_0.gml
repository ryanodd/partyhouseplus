if (!set)
{
    set = true;
    
    switch (shotangle)
    {
        case 0:
            image_index = 1;
            break;
        
        case 1:
            image_index = 2;
            break;
        
        case 2:
            image_index = 3;
            break;
        
        case 3:
            image_index = 4;
            break;
        
        case 4:
            image_index = 5;
            break;
        
        case 5:
            image_index = 4;
            image_xscale = -1;
            break;
        
        case 6:
            image_index = 3;
            image_xscale = -1;
            break;
        
        case 7:
            image_index = 2;
            image_xscale = -1;
            break;
        
        case 8:
            image_index = 1;
            image_xscale = -1;
            break;
        
        default:
            break;
    }
}

var target = instance_place(x, y, o47__pEnemy);

if (verify(target))
{
    with (target)
    {
        hit = true;
        hitx = other.x;
        hity = other.y;
        hitangle = other.shotangle;
    }
    
    if (target.invincible)
    {
        with (o47_Control)
            scrSfx(soundEnemyInvincible, 30);
    }
    else
    {
        with (target)
        {
            hp -= other.damage;
            hitstun = hitstunTime;
            
            if (hp > 0)
            {
                if (hpdefault >= 7)
                {
                    with (o47_Control)
                        scrSfx(soundEnemyDamage, 30);
                }
            }
            else
            {
                scr47PlayerScore(enemypoint);
                killedByPlayer = true;
                event_user(0);
            }
        }
    }
    
    var _fx = scrFX(s47_ExplosionSmall, 1, x, y);
    _fx.depth = -100;
    instance_destroy();
}

if (!scrOnScreenEx(-8))
    instance_destroy();
