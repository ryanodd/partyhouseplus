z -= zspd;
scr08_perspective();

if (z <= 0)
{
    for (var i = 0; i < 4; i += spread)
    {
        var bdir = 90 * i;
        var _x = xAim + lengthdir_x(8, bdir);
        var _y = yAim + lengthdir_y(8, bdir);
        var bul = instance_create(_x, _y, o08_fBul01);
        bul.direction = bdir;
    }
    
    var fx = instance_create(xP, yP, oFx2);
    fx.sprite_index = sWCircle;
    fx.image_index = 1;
    fx.depth = -10;
    
    with (warn)
        instance_destroy();
    
    instance_destroy();
    exit;
}

if (tAnim++ == 2)
{
    tAnim = 0;
    stepAnim++;
    
    if (stepAnim > 3)
        stepAnim = 0;
    
    sprite_index = spt[stepAnim];
}

scr08_spriteSel();
