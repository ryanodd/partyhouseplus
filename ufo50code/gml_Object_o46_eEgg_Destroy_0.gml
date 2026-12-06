if (life < 1)
{
    muteBGM();
    
    if (verify(o46_Mas))
        scrSfx(o46_Mas.soundBossDie, 80);
    
    var dfx = instance_create(x, y, o46_BossDeath);
    dfx.sprite_index = sprite_index;
    dfx.image_index = image_index;
    
    with (o46__eBulletPar)
        instance_destroy();
    
    with (o46__EnemyPar)
        instance_destroy();
    
    var levend = instance_create(x, y, o46_LevelEnd);
    levend.bonusTimer = bonusTimer;
    levend.state = 0;
    scrWin(global.GARDEN_WIN);
}
