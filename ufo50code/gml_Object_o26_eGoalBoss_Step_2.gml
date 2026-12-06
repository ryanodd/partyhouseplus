event_inherited();

if (hp < 1)
{
    with (o26__Game)
    {
        muteBGM();
        stateBGM = 0;
        scrSfx(soundBossDie, 65);
    }
    
    instance_create(x, y, oFX_Pow);
    
    for (var i = 0; i < 5; i++)
    {
        var obj = instance_create(other.x, other.y, o26_EnemyDead);
        obj.type = 6;
        obj.val = 3;
        obj.direction = 130 - (20 * i);
        obj = instance_create(x, y, oFX_StarRotate);
        obj.speed = 5;
        obj.direction = rand(1, 360);
    }
    
    with (o26_eHockeyBoss)
    {
        instance_create(x, y, oFX_CloudPuff);
        instance_destroy();
    }
    
    with (o26_shotPuck)
        instance_destroy();
    
    with (o26__Game)
    {
        alarm[10] = 1;
        endWorld = true;
    }
    
    instance_destroy();
}
