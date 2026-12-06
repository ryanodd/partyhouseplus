if (life < 1)
{
    muteBGM();
    
    if (verify(o46_Mas))
        scrSfx(o46_Mas.soundBossDie, 80);
    
    with (o46_eDreamHead)
    {
        scr46_FxPuff(x, y, 0);
        instance_destroy();
    }
    
    with (o46_eDreamBody)
    {
        scrFX(s46_FxDust, 1/3, x, y);
        instance_destroy();
    }
    
    with (o46__eBulletPar)
        instance_destroy();
    
    with (o46__EnemyPar)
        instance_destroy();
    
    var dfx = instance_create(x, y, o46_BossDeath);
    dfx.sprite_index = sprite_index;
    dfx.image_index = image_index;
    var levend = instance_create(x, y, o46_LevelEnd);
    levend.bonusTimer = bonusTimer;
    levend.state = 0;
}
