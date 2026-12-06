muteBGM();

with (wall)
    instance_destroy();

with (o24_eCloud)
{
    var fx = scrFX(s24_FxSmoke, 1/3, x, y);
    instance_destroy();
}

with (o24_eBullet11)
{
    var fx = scrFX(s24_FxSmoke, 1/3, x, y);
    instance_destroy();
}

with (o24_FireHaz)
{
    var fx = scrFX(s24_FxSmoke, 1/3, x, y);
    instance_destroy();
}

with (o24_eLordDrone)
{
    repeat (6)
        var fx = scrFX(s24_FxSmoke, 1/3, x + scrIRandomRange(-16, 16), y + scrIRandomRange(-16, 16));
    
    instance_destroy();
}

with (o24_eLordSpawn)
{
    repeat (3)
        var fx = scrFX(s24_FxSmoke, 1/3, x + scrIRandomRange(-6, 6), y + scrIRandomRange(-8, 8));
    
    instance_destroy();
}

var trans = instance_create(x, y, o24_StageEnd);
trans.num = 2;
trans.t = -240;
