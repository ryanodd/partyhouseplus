if (other.invincibility == 0 && other.hp > 0 && other.mode > 0 && other.z >= -8)
{
    if ((other.mode == 1 || other.mode == 2 || other.mode > 4) && (direction div 90) != other.dir)
    {
        with (o45__Game)
            scrSfx(soundHawkBlock, 50, false, false);
        
        instance_destroy();
        other.speed = 0;
        other.mode = 3;
        other.moveCount = 1.5;
        other.direction = direction;
        other.speed = 4;
        scrCreateBullet(o45_eBulletTop, other.x, other.y, -1, o45__pTop.x, o45__pTop.y, 4);
        exit;
    }
    
    with (other.id)
    {
        path_end();
        path_clear_points(patrolPath);
    }
    
    if (tranq && other.sleepCount == 0)
    {
        with (o45__Game)
            scrSfx(soundEnemySleep, 50, false, false);
        
        other.pursuePointX = (o45__pTop.x div 8) * 8;
        other.pursuePointY = (o45__pTop.y div 8) * 8;
        other.sleepCount = other.sleepCountMax;
    }
    else
    {
        other.pursuePointX = (o45__pTop.x div 8) * 8;
        other.pursuePointY = (o45__pTop.y div 8) * 8;
        other.mode = 10;
        other.hp -= damage;
        
        if (other.hp > 0)
        {
            with (o45__Game)
                scrSfx(soundEnemyDamage, 50, false, false);
        }
        else
        {
            with (o45__Game)
                scrSfx(soundHawkDie, 80, false, false);
        }
        
        if (instance_exists(o45_guin_AsimovTop))
        {
            other.mode = 3;
            other.moveCount = 80;
        }
    }
    
    other.direction = direction;
    other.speed = 4;
    
    with (other.id)
    {
        invincibility = 10;
        blink = 10;
        alarm[11] = 1;
    }
    
    instance_create(x, y, oFX_Pow);
    instance_destroy();
}
