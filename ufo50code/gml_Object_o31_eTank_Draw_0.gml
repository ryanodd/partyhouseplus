if (stateM == 1 && face == -1)
{
    if (dFlash == 1 || dFlash == 2 || dFlash == 5 || dFlash == 6)
        scrSpriteColored(sprite_index, image_index, x + 64, y, face, 1, global.palette[9]);
    else
        draw_sprite_ext(sprite_index, image_index, x + 64, y, face, 1, 0, c_white, 1);
    
    if (dFlash > 0)
        dFlash--;
}
else
{
    event_inherited();
}
