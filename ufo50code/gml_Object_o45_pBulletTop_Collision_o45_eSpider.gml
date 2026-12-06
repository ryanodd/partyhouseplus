if (other.invincibility == 0 && other.hp > 0)
{
    if (tranq && other.sleepCount == 0)
    {
        with (o45__Game)
            scrSfx(soundEnemyDeflect, 50, false, false);
        
        with (instance_create(x, y, oFX_TimedSprite))
        {
            sprite_index = other.sprite_index;
            image_index = other.direction / 90;
            direction = other.direction - 180;
            speed = 1;
            alarm[0] = 20;
            flicker = true;
        }
    }
    else
    {
        other.hp -= damage;
        other.direction = direction;
        other.speed = 4;
        
        with (other.id)
        {
            invincibility = 10;
            blink = 10;
            alarm[11] = 1;
        }
        
        instance_create(x, y, oFX_Pow);
    }
    
    instance_destroy();
}
