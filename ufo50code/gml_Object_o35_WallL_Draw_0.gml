if (Nsprite != -1)
{
    draw_sprite_part(Nsprite, Nindex, 0, 0, 64, 216, x, y);
}
else
{
    if (FNsprite != -1)
        draw_sprite_part(FNsprite, FNindex, 80, 0, 32, 216, x, y);
    
    if (FFsprite != -1)
    {
        draw_sprite_part(FFsprite, FFindex, 0, 0, 48 - (8 * FFindex), 216, x + 16, y + 80);
        
        if (FFindex == 1)
            draw_sprite_part_ext(FFsprite, FFindex, 20, 0, 8, 216, x + 64, y + 80, -1, 1, c_white, 1);
    }
}

if (Fsprite != -1)
{
    draw_sprite_part(Fsprite, Findex, 64, 0, 32, 216, x + 64, y);
}
else
{
    var _fside = s35_WallBackB;
    
    if (o35_Game.currentEnviron == 1)
        _fside = s35_2_WallBackB;
    
    if (o35_Game.currentEnviron == 2)
        _fside = s35_3_WallBackB;
    
    draw_sprite_part(_fside, 2, 8, 0, 16, 216, x + 64, y + 80);
}

if (Nindex == 1)
    exit;

with (o35__Enemy)
{
    if (x < 244)
    {
        draw_sprite_general(s35_eShadow, 0, 0, 64, clamp(96 - (max(x, 96) - 48), 13, 96), 64, 144, ((y + z) - 48) + clamp(max(x, 96) - 64, 0, 224), 1, 1, -90, c_white, c_white, c_white, c_white, 1);
        draw_sprite_part(s35_eShadow, 0, clamp(96 - (max(x, 96) - 48), 0, 96), 64, 96, 64, (x - 48) + clamp(96 - (max(x, 96) - 48), 0, 96), y + z);
    }
}
