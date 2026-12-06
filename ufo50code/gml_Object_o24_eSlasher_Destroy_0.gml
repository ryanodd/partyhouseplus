if (!shotKilled)
    exit;

with (wpn)
    instance_destroy();

if (!verify(o24_eWinger))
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
