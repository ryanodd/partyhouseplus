if (other.invincibility == 0)
{
    if (!other.planted && !other.poise && instance_exists(oPlayer))
    {
        other.direction = point_direction(oPlayer.x, oPlayer.y, other.x, other.y);
        other.speed = 4;
    }
    
    if (other.type == 666)
    {
        if (other.sprite_index == s37_eTickOpen)
        {
            with (other)
            {
                sprite_index = s37_eTick;
                state = 0;
                moveCount = 20;
            }
        }
        else
        {
            exit;
        }
    }
    
    other.hp -= damage;
    other.damageTaken += damage;
    
    with (other)
    {
        if (drippy)
        {
            var ob = instance_create(x, y, o37_eDrip);
            ob.z = 0.1;
            ob.zVel = rand(2, 4);
            ob.speed = ob.zVel;
            ob.direciton = rand(1, 360);
        }
        
        if (hp > 0)
        {
            if (verify(o37_Game))
                scrSfx(o37_Game.soundEnemyDamage, 30);
            
            invincibility = 10;
            blink = 10;
            alarm[11] = 1;
        }
        else
        {
            if (verify(o37_Game))
                scrSfx(o37_Game.soundEnemyDie[scrChoose(0, 1, 2)], 50);
            
            scr37_EnemyDie();
        }
    }
    
    if (speed > 0)
        instance_destroy();
}
