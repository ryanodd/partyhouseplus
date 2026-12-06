vspeed = approach(vspeed, 0, 0.05);

if (vspeed == 0)
{
    scrSfx(sfx_bomb00, 65);
    instance_create(x, y, o17_ExplosionGen);
    instance_create(x, y, o17_ExplosionBomb);
    
    with (o17__Enemy)
    {
        if (distance_to_point(other.x, other.y) < 80)
        {
            hp -= 900;
            blink = blinkTime * 15;
        }
    }
    
    with (o17__Obstacle)
    {
        if (distance_to_point(other.x, other.y) < 80)
        {
            hp -= 900;
            blink = blinkTime * 15;
        }
    }
    
    with (o17__EnemyShot)
    {
        if (verify(oPlayer))
        {
            if (distance_to_point(oPlayer.x, oPlayer.y - 80) < 80)
                instance_destroy();
        }
    }
    
    instance_destroy();
}
