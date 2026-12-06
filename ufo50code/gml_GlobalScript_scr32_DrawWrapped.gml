function scr32_DrawWrapped(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7)
{
    draw_sprite_ext(arg0, arg1, arg2, arg3, arg4, arg5, 0, c_white, 1);
    var _margin = 512;
    
    if (arg6 < _margin)
        draw_sprite_ext(arg0, arg1, arg2 - 5120, arg3, arg4, arg5, 0, c_white, 1);
    else if (arg6 >= (5120 - _margin))
        draw_sprite_ext(arg0, arg1, arg2 + 5120, arg3, arg4, arg5, 0, c_white, 1);
    
    if (arg7 < _margin)
        draw_sprite_ext(arg0, arg1, arg2, arg3 - 5120, arg4, arg5, 0, c_white, 1);
    else if (arg7 >= (5120 - _margin))
        draw_sprite_ext(arg0, arg1, arg2, arg3 + 5120, arg4, arg5, 0, c_white, 1);
}
