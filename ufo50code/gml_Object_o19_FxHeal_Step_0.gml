if (t++ >= 4)
{
    t = 0;
    var xx = (x - 16) + (step * 12) + scrIRandomRange(-4, 4);
    var yy = y + 24 + scrIRandomRange(-8, 8);
    var fx = scrFX(s19_FxHeal, 0.2, xx, yy);
    fx.direction = 90;
    fx.speed = scrRandomRange(0.33, 1) + 2;
    fx.depth = depth;
    
    if (step++ >= 3)
        instance_destroy();
}
