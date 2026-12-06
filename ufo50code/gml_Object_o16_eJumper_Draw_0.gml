var xOff = 0;

if (face == -1)
    xOff = 16;

if (dFlash > 0)
{
    if ((dFlash % 3) > 1)
        draw_sprite_ext(sprite_index, image_index, x + xOff, y, face, 1, 0, c_white, 1);
    
    dFlash--;
}
else
{
    draw_sprite_ext(sprite_index, image_index, x + xOff, y, face, 1, 0, c_white, 1);
}
