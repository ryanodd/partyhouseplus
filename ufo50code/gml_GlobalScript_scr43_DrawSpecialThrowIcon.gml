function scr43_DrawSpecialThrowIcon(arg0, arg1, arg2)
{
    if (arg0 == ST_FLAMING)
        draw_sprite(s43_SpecialFlaming, 0, arg1, arg2);
    
    if (arg0 == ST_BOMB)
        draw_sprite(s43_SpecialBomb, 0, arg1, arg2);
    
    if (arg0 == ST_BOOMERANG)
        draw_sprite(s43_SpecialBoomerang, 0, arg1, arg2);
    
    if (arg0 == ST_WAVE)
        draw_sprite(s43_SpecialWave, 0, arg1, arg2);
    
    if (arg0 == ST_BANANA)
        draw_sprite(s43_SpecialBanana, 0, arg1, arg2);
    
    if (arg0 == ST_DRONE)
        draw_sprite(s43_SpecialDronePropellor, 0, arg1, arg2);
    
    return true;
}
