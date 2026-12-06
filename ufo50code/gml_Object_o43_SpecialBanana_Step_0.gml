event_inherited();

if ((team == 1 && x <= 192 && deltaX < 0) || (team == 2 && x >= 192 && deltaX > 0))
{
    deltaX *= 0.92;
    deltaY *= 0.92;
    KNOCKDOWN_OBJECT = false;
}

if (deltaX == 0 && deltaY == 0)
{
    if (explodeTimer == 0)
    {
        scrSfx(o43_Game.soundExplosionWarn, 70);
        image_speed = 1/3;
    }
    
    explodeTimer++;
    
    if (explodeTimer >= 50)
    {
        scrSfx(o43_Game.soundExplosion, 75);
        var ex = instance_create(x, y, o43_SpecialExplosion);
        ex.spawnItem = o43_Beanbag;
        var rad = 32;
        var diag = rad / sqrt(2);
        ex = instance_create(x + diag, y - diag, o43_SpecialExplosion);
        ex.spawnItem = o43_BananaPeel;
        ex = instance_create(x, y - rad, o43_SpecialExplosion);
        ex.spawnItem = o43_BananaPeel;
        ex = instance_create(x - diag, y - diag, o43_SpecialExplosion);
        ex.spawnItem = o43_BananaPeel;
        ex = instance_create(x - rad, y, o43_SpecialExplosion);
        ex.spawnItem = o43_BananaPeel;
        ex = instance_create(x - diag, y + diag, o43_SpecialExplosion);
        ex.spawnItem = o43_BananaPeel;
        ex = instance_create(x, y + rad, o43_SpecialExplosion);
        ex.spawnItem = o43_BananaPeel;
        ex = instance_create(x + diag, y + diag, o43_SpecialExplosion);
        ex.spawnItem = o43_BananaPeel;
        ex = instance_create(x + rad, y, o43_SpecialExplosion);
        ex.spawnItem = o43_BananaPeel;
        instance_destroy();
    }
}
