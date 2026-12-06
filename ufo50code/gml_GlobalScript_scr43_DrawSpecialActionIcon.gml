function scr43_DrawSpecialActionIcon(arg0, arg1, arg2)
{
    if (arg0 == SA_VORTEX)
        draw_sprite(s43_Vortex, 0, arg1, arg2);
    
    if (arg0 == SA_QUAKE)
        draw_sprite(s43_Quake, 0, arg1, arg2);
    
    if (arg0 == SA_BALLOON)
        draw_sprite(s43_WaterBalloon, 0, arg1, arg2);
    
    if (arg0 == SA_REPEL)
        draw_sprite(s43_Repel, 0, arg1, arg2);
    
    if (arg0 == SA_VORTEX_PLUS)
        draw_sprite(s43_VortexPlus, 0, arg1, arg2);
    
    if (arg0 == SA_MAGNET)
        draw_sprite(s43_Magnet, 0, arg1, arg2);
    
    return true;
}
