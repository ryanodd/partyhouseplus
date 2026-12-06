t2++;

if (!init)
{
    x = round(x);
    y = round(y);
    
    switch (type)
    {
        case 0:
            t = scrIRandomRange(0, 3) * 3;
            break;
        
        case 1:
            t = scrIRandomRange(3, 5) * 2;
            break;
        
        case 2:
            t = scrIRandomRange(2, 5) * 3;
            siz = scrIRandomRange(2, 6);
            break;
        
        case 3:
            t = 0;
            siz = scrIRandomRange(12, 32);
            break;
        
        case 4:
            t = 0;
            break;
        
        case 10:
            t = 120;
            break;
    }
    
    init = true;
}

if (type == 0)
{
    if ((t % 3) == 0)
    {
        var xfx = x + scrIRandomRange(-12, 12);
        var yfx = y + scrIRandomRange(-12, 12);
        var fx = scrFX(sFX_ExplosionSmall, 0.2, xfx, yfx);
        fx.flickerMode = true;
        fx.flickerOn = 2;
        fx.depth = 400;
    }
}
else if (type == 1)
{
    if ((t % 2) == 0)
    {
        dir = scrWrap(dir + 90, 360);
        
        for (var i = 0; i < 2; i++)
        {
            var xfx = round(x + lengthdir_x(8 + (t2 * 4), dir + (180 * i)));
            var yfx = round(y + lengthdir_y(8 + (t2 * 4), dir + (180 * i)));
            var fx = scrFX(sFX_ExplosionSmall, 0.2, xfx, yfx);
            fx.flickerMode = true;
            fx.flickerOn = 2;
            fx.depth = 400;
        }
    }
}
else if (type == 2)
{
    if ((t % 3) == 0)
    {
        dir = scrWrap(dir + (60 * rot), 360);
        var xfx = round(x + lengthdir_x(t2 * siz, dir));
        var yfx = round(y + lengthdir_y(t2 * siz, dir));
        var fx = scrFX(sFX_ExplosionSmall, 0.2, xfx, yfx);
        fx.flickerMode = true;
        fx.flickerOn = 2;
        fx.depth = 400;
    }
}
else if (type == 3)
{
    for (var i = 0; i < 5; i++)
    {
        var xfx = round(x + lengthdir_x(siz, dir + (72 * i)));
        var yfx = round(y + lengthdir_y(siz, dir + (72 * i)));
        var fx = scrFX(sFX_ExplosionSmall, 0.2, xfx, yfx);
        fx.flickerMode = true;
        fx.flickerOn = 2;
        fx.flicker = i % 3;
        fx.depth = 400;
    }
}
else if (type == 4)
{
    var fx = scrFX(sFX_ExplosionBig, 0.2, x, y);
    fx.flickerMode = true;
    fx.flickerOn = 2;
    fx.depth = 400;
}
else if (type == 10)
{
    if ((t % 4) == 0)
    {
        var xfx = x + scrIRandomRange(-32, 32);
        var yfx = y + scrIRandomRange(-32, 32);
        var fx = scrFX(sFX_ExplosionBig, 0.2, xfx, yfx);
        fx.flickerMode = true;
        fx.flickerOn = 2;
        fx.depth = 400;
        
        if (scrIRandomRange(0, 3) == 0)
        {
            var rdir = scrIRandomRange(0, 11) * 30;
            xfx = round(xfx + lengthdir_x(32, rdir));
            xfx = round(xfx + lengthdir_x(32, rdir));
            fx = scrFX(sFX_ExplosionSmall, 0.2, xfx, yfx);
            fx.flickerMode = true;
            fx.flickerOn = 2;
            fx.depth = 400;
        }
    }
}

if (t-- <= 0)
    instance_destroy();
