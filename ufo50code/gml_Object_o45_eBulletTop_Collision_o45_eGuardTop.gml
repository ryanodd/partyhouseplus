if (other.id == shotFrom)
    exit;

if (other.invincibility == 0 && other.hp > 0)
{
    with (other.id)
        path_end();
    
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
        other.hp -= 0;
        
        if (other.hp > 0)
        {
            with (o45__Game)
                scrSfx(soundEnemyDamage, 50, false, false);
        }
        else
        {
            with (o45__Game)
                scrSfx(soundEnemyDie, 55, false, false);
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
