var xDraw = round(x);
var yDraw = round(y);

if (tStun > 0)
{
    xDraw += scrChoose(-1, 0, 0, 1);
    yDraw += scrChoose(-1, 0, 0, 1);
}

if (!(dFlash == 1 || dFlash == 2 || dFlash == 5 || dFlash == 6))
    draw_sprite_ext(sprite_index, image_index, xDraw, yDraw, face, 1, dir, c_white, 1);

if (dFlash > 0)
    dFlash--;
