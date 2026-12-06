if (Nsprite != -1)
{
    draw_sprite_part_ext(Nsprite, Nindex, 0, 0, 64, 216, x, y, -1, 1, c_white, 1);
}
else
{
    if (FNsprite != -1)
        draw_sprite_part_ext(FNsprite, FNindex, 80, 0, 32, 216, x, y, -1, 1, c_white, 1);
    
    if (FFsprite != -1)
    {
        draw_sprite_part_ext(FFsprite, FFindex, 0, 0, 48 - (8 * FFindex), 216, x - 16, y + 80, -1, 1, c_white, 1);
        
        if (FFindex == 1)
            draw_sprite_part_ext(FFsprite, FFindex, 20, 0, 8, 216, x - 64, y + 80, 1, 1, c_white, 1);
    }
}

if (Fsprite != -1)
{
    draw_sprite_part_ext(Fsprite, Findex, 64, 0, 32, 216, x - 64, y, -1, 1, c_white, 1);
}
else
{
    var _fside = s35_WallBackB;
    
    if (o35_Game.currentEnviron == 1)
        _fside = s35_2_WallBackB;
    
    if (o35_Game.currentEnviron == 2)
        _fside = s35_3_WallBackB;
    
    draw_sprite_part_ext(_fside, 2, 8, 0, 16, 216, x - 64, y + 80, -1, 1, c_white, 1);
}

if (Nindex == 1)
    exit;

with (o35__Enemy)
{
    if (x > 224)
    {
        draw_sprite_general(s35_eShadow, 0, 0, 64, clamp(24 + (min(x, 288) - 256), 13, 96), 64, 320, (y + z + 216) - 8 - clamp(min(x, 288) - 64, 0, 224), 1, 1, -90, c_white, c_white, c_white, c_white, 1);
        draw_sprite_part(s35_eShadow, 0, 0, 64, clamp(96 - (min(x, 288) - 240), 0, 96), 64, min(x, 288) - 48, y + z);
    }
}
