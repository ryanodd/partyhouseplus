if (!popin)
    exit;

if (dFlash > 0)
{
    dFlash = 0;
    exit;
}

var xOff = 0;
var yOff = yDrawOffset;

if (tPhotoDamage > 0)
{
    xOff += rand(-4, 4);
    yOff += rand(-4, 4);
}

draw_sprite_ext(sprite_index, image_index, x + xOff, y + yOff, 1, 1, image_angle, c_white, 1);
