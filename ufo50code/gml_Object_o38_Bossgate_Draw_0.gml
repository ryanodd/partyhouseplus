if (state < 10)
{
    if (img < 6)
        draw_sprite(sprite_index, img, x, y);
    
    if (img < 7)
        draw_sprite(sprite_index, max(img - 1, 0), x, y - 16);
    
    draw_sprite(sprite_index, max(img - 2, 0), x, y - 32);
}

if (pilotState == 1 && pilotLerp > 0 && instance_exists(oUFO))
{
    if (pilotLerp < 60)
        draw_sprite(sUFO, ci[59], px, py);
    else
        draw_sprite(sUFO, ci[59], cx[59], cy[59]);
}
