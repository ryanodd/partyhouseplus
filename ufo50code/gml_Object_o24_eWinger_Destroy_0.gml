if (!shotKilled)
    exit;

if (!verify(o24_eSlasher))
{
    muteBGM();
    
    with (o24_eCloud)
    {
        var fx = scrFX(s24_FxSmoke, 1/3, x, y);
        instance_destroy();
    }
    
    var trans = instance_create(x, y, o24_StageEnd);
    trans.num = 1;
}
