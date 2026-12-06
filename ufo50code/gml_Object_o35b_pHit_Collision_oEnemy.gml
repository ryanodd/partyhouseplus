other.speed = 3;
other.direction = point_direction(o35b__Player.x, o35b__Player.y, other.x, other.y);

with (instance_create(other.x, other.y, oFX_Pow))
    depth = -1000;

other.hp -= 5;

if (other.hp < 1)
{
    with (o35b__Game)
        scrSfx(soundDie, 60);
    
    other.hp = 0;
    
    with (other)
        instance_destroy();
}
else
{
    with (o35b__Game)
        scrSfx(soundDamage, 40);
}

with (o35b__Game)
{
    if (!verify(oEnemy))
    {
        miscCount = 100;
        state = -3;
    }
}

instance_destroy();
