if (!scrOnScreenEx(0))
    exit;

if (state == 5)
{
    if (t < 8 || (t % 3) == 0)
        exit;
}

var xOff = 0;

if (state == 1)
{
    if (t >= 90)
        xOff = scrChoose(-1, 0, 0, 0, 1);
}

draw_sprite_ext(sprite_index, image_index, x + xOff, y, face, 1, 0, c_white, 1);
