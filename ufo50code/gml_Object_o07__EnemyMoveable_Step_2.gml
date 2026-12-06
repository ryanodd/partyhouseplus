event_inherited();

if (hp < 1)
{
    with (o07__Game)
        scrSfx(soundEnemyDie, 50, false, false);
    
    if (enemySize == 0)
    {
        instance_create(x, y, oFX_ExplosionSmall);
        
        with (instance_create(x, y, o07_ExplosionGen))
        {
            explosionNum = 3;
            explosionRadius = 8;
        }
        
        scrCreateBullet(oFX_ExplosionSmall, x, y, rand(1, 360), -1, -1, 3);
    }
    else
    {
        instance_create(x, y, oFX_ExplosionBig);
        instance_create(x, y, o07_ExplosionGen);
        scrCreateBullet(oFX_ExplosionSmall, x, y, rand(1, 360), -1, -1, 3);
    }
    
    instance_destroy();
}
