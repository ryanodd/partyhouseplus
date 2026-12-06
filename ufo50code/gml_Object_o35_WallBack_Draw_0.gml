if (FLindex == 0)
{
    draw_sprite(FLsprite, FLindex, x, y);
}
else
{
    if (FFsprite == -1)
        draw_sprite_part(FLsprite, 2, 16, 0, 32, 64, x + 16, y);
    
    if (FLcrop >= 0)
        draw_sprite_part(FLsprite, 1, 20, 0, 24, 64, x - (8 * (abs(FLcrop) == 32 || abs(FLcrop) == 8)), y + 1);
    
    draw_sprite_part(FLsprite, FLindex, 0, 0, 24 - abs(FLcrop), 64, x, y);
    
    if (FRcrop >= 0)
        draw_sprite_part(FRsprite, 1, 20, 0, 24, 64, x + 42 + (8 * (abs(FRcrop) == 32 || abs(FRcrop) == 8)), y + 1);
    
    draw_sprite_part_ext(FRsprite, FRindex, 0, 0, 24 - abs(FRcrop), 64, x + 64, y, -1, 1, c_white, 1);
    
    if (FFsprite != -1)
        draw_sprite_part(FFsprite, 1, 21, 0, 22, 64, x + 24, y + 1);
}
