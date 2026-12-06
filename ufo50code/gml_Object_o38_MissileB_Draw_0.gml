if (dflash == 0)
{
    if (tt < 240 || global.halfTime == 0)
    {
        var rot = floor(direction / 90) * 90;
        draw_sprite_ext(sprite_index, image_index + iFlash, round(x), round(y), 1, 1, rot, c_white, 1);
    }
}
else
{
    dflash = 0;
}
