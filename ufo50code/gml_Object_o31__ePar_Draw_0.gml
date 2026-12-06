var xDraw = round(x);
var yDraw = round(y);

if (tStun > 0)
{
    xDraw += scrChoose(-1, 0, 0, 1);
    yDraw += scrChoose(-1, 0, 0, 1);
}

if ((damageFlashes == 1 && (dFlash == 5 || dFlash == 6)) || (damageFlashes == 2 && (dFlash == 1 || dFlash == 2 || dFlash == 5 || dFlash == 6)))
    scrSpriteColored(sprite_index, image_index, xDraw, yDraw, face, 1, global.palette[9]);
else
    draw_sprite_ext(sprite_index, image_index, xDraw, yDraw, face, 1, 0, c_white, 1);

if (dFlash > 0)
    dFlash--;
