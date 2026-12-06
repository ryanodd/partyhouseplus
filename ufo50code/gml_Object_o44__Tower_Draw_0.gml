var img = type;

if (tUpgradeFx > 0 && (tUpgradeFx % 10) < 5)
{
    if (type < 4)
        img = 0;
    else if (type < 6)
        img = 1;
    else if (type < 8)
        img = 2;
    else
        img = 3;
}

if (tFireBuffFx > 0)
    draw_sprite(s44_FxFirebuff, 0, x, y - 16 - floor((tFireBuffFxMax - tFireBuffFx) / 8));

if (faceLeft)
    draw_sprite_ext(sprite_index, img, x + 16, y, -1, 1, 0, c_white, 1);
else
    draw_sprite_ext(sprite_index, img, x, y, 1, 1, 0, c_white, 1);
