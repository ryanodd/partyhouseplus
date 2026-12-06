if (scrOnScreenEx(16))
{
    var fx = scrFX(sFX_StarRotate, 0.5, x + scrIRandomRange(-4, 4), y + scrIRandomRange(-4, 4));
    fx.direction = 90;
    fx.speed = rand(1, 3);
    fx.depth = depth;
    fx.flickerMode = true;
}

if (active)
    alarm[0] = 10;
