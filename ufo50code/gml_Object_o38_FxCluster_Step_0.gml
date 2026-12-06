if (explosionType == 0)
{
    if (t++ >= tMax)
    {
        t = 0;
        var xx = x + scrIRandomRange(-xVar, xVar);
        var yy = y + scrIRandomRange(-yVar, yVar);
        var safety = 0;
        
        while (abs(xx - xPre) <= 4 && abs(yy - yPre) <= 4)
        {
            xx = x + scrIRandomRange(-xVar, xVar);
            yy = y + scrIRandomRange(-yVar, yVar);
            
            if (safety++ >= 5)
                break;
        }
        
        xPre = xx;
        yPre = yy;
        
        if (img == s38_ExplosionSmall && scrIRandomRange(0, 5) == 0)
            img = s38_ExplosionSmallB;
        
        var fx = scrFX(img, iSpd, xx, yy);
        fx.depth = -10 - step;
        
        if (step++ >= (stepMax - 1))
            instance_destroy();
    }
}
else if (explosionType == 1)
{
    var xx = round(x + lengthdir_x(len, dir));
    var yy = round(y + lengthdir_y(len, dir));
    
    if (img == s38_ExplosionSmall && scrIRandomRange(0, 5) == 0)
        img = s38_ExplosionSmallB;
    
    var fx = scrFX(img, iSpd, xx, yy);
    fx.depth = -10 - step;
    dir += 45;
    dir = scrWrap(dir, 360);
    len += 4;
    
    if (step++ >= (stepMax - 1))
        instance_destroy();
}
