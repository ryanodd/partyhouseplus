if (hp < 1)
{
    if (deathStyle == 0)
    {
        with (o07__Game)
            scrSfx(soundEnemyDie, 50, false, false);
        
        instance_create(x, y, oFX_ExplosionBig);
        instance_create(x, y, o07_ExplosionGen);
        scrCreateBullet(oFX_ExplosionSmall, x, y, rand(1, 360), -1, -1, 3);
    }
    else if (deathStyle == 1)
    {
        instance_create(x, y, oFX_ExplosionSmall);
    }
    else if (deathStyle == 2)
    {
        with (o07__Game)
            scrSfx(soundEnemyDieBig, 60);
    }
    
    instance_destroy();
}
