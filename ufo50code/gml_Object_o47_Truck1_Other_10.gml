if (scrOnScreenEx(8))
{
    with (o47_Control)
        scrSfx(soundEnemyExplodeAttack, 60);
    
    for (var i = 0; i < 4; i++)
    {
        var myDebris = instance_create(x, y - 16, o47_eBullet);
        
        with (myDebris)
        {
            direction = 45 + (i * 30);
            speed = 1;
            gravity = 0.025;
            maxspeed = 1.5;
        }
    }
}

event_inherited();
