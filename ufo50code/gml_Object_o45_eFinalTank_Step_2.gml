event_inherited();

if (hp < 1)
{
    if (!deathSfx)
    {
        with (o45__Game)
            scrSfx(soundExplosionBig, 70, false, false);
        
        deathSfx = true;
    }
    
    with (o45_eSki)
        hp = 0;
    
    if (deathCount == 0)
    {
        if (worth > 0)
            scr45_GainScore(1, worth, x, y - 16);
    }
    
    deathCount++;
    hspeed = approach(hspeed, -deathCount / 100, 0.01);
    
    if (x < (o45__Game.areaX - 72))
        instance_destroy();
    
    if ((deathCount % 10) == 0)
        instance_create(x + scrIRandomRange(-64, 64), y + scrIRandomRange(-64, 2), scrChoose(oFX_ExplosionBig, oFX_ExplosionSmall));
}
