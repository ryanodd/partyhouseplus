if (!popin)
    exit;

if (state < 1)
    exit;

if (dFlash > 0)
{
    dFlash = 0;
    exit;
}

var xOff = 0;
var yOff = 0;

if (tPhotoDamage > 0)
{
    xOff = rand(-4, 4);
    yOff = rand(-4, 4);
}

if (state != 1 || global.halfTime)
    draw_sprite_ext(sprite_index, image_index, x + xOff, yy + yOff + ySine, 1, 1, image_angle, c_white, 1);

if (photoed || (tDraw > 0 && (tDraw % 10) > 2))
{
    for (var i = 0; i < 8; i++)
    {
        var iBar;
        
        if (i < ((life / lifeMax) * 8))
            iBar = 0;
        else
            iBar = 1;
        
        draw_sprite(s46_BossBar, 2 + iBar, (x - 16) + (4 * i), yy + ySine + 24);
    }
}

if (cartState == 1)
{
    var xWarn = xCart[cNum] + lengthdir_x(16, dirCart[cNum]);
    var yWarn = yCart[cNum] + lengthdir_y(16, dirCart[cNum]);
    draw_sprite(s46_Warn, tCartImg, xWarn, yWarn);
}
