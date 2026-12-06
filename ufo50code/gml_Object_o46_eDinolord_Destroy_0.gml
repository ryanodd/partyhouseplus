if (ds_exists(dsFlame, ds_type_list))
    ds_list_destroy(dsFlame);

dsFlame = -1;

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
    
    with (o46_eZapp)
        state = 9;
    
    for (var i = 0; i < 6; i++)
    {
        if (instance_exists(neck[i]))
        {
            with (neck[i])
            {
                var fxx = scrFX(s46_Puff, 1/3, x, y);
                fxx.image_index = 2;
                instance_destroy();
            }
        }
    }
    
    if (instance_exists(body))
    {
        with (body)
        {
            bonusTimer = other.bonusTimer;
            sprite_index = s46_eDinolordEnd;
            image_index = 0;
            image_speed = 0;
            state = 10;
        }
    }
}
