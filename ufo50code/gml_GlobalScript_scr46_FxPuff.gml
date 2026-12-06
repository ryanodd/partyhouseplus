function scr46_FxPuff(arg0, arg1, arg2)
{
    var xfx, yfx;
    
    if (arg2 < 1)
    {
        numfx = 1;
        xfx[0] = arg0;
        yfx[0] = arg1;
    }
    else
    {
        numfx = 3;
        var rfx = scrIRandomRange(0, 6) * 20;
        
        for (var i = 0; i < numfx; i++)
        {
            xfx[i] = arg0 + lengthdir_x(18, rfx + (120 * i));
            yfx[i] = arg1 + lengthdir_y(18, rfx + (120 * i));
        }
    }
    
    for (var i = 0; i < numfx; i++)
    {
        var fxxx = scrFX(s46_Puff, 1/3, xfx[i], yfx[i]);
        fxxx.image_index = 2 - i;
        
        if (arg2 == -1)
            exit;
        
        var stardir = scrChoose(0, 30, 60);
        
        for (var j = 0; j < 3; j++)
        {
            var spark = instance_create(xfx[i], yfx[i], o46_FxSpark);
            spark.direction = stardir + (j * 120) + scrChoose(-20, -10, 0, 10, 20);
            spark.speed = scrChoose(3, 4, 5);
        }
    }
}
