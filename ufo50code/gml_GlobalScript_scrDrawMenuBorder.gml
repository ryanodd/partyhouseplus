function scrDrawMenuBorder(arg0, arg1, arg2, arg3)
{
    draw_set_color(c_black);
    draw_rectangle(arg0, arg1, (arg0 + arg2) - 1, (arg1 + arg3) - 1, false);
    draw_sprite_ext(sMenuBorderDefault, 0, arg0, arg1, 1, 1, 0, image_blend, image_alpha);
    
    if (((arg2 - 32) / 16) > 0)
        draw_sprite_ext(sMenuBorderDefault, 1, arg0 + 16, arg1, (arg2 - 32) / 16, 1, 0, image_blend, image_alpha);
    
    draw_sprite_ext(sMenuBorderDefault, 0, arg0 + arg2, arg1, 1, 1, 270, image_blend, image_alpha);
    
    if (((arg3 - 32) / 16) > 0)
        draw_sprite_ext(sMenuBorderDefault, 1, arg0, arg1 + 16, -(arg3 - 32) / 16, 1, 90, image_blend, image_alpha);
    
    draw_sprite_ext(sMenuBorderDefault, 0, arg0 + arg2, arg1 + arg3, 1, 1, 180, image_blend, image_alpha);
    
    if (((arg3 - 32) / 16) > 0)
        draw_sprite_ext(sMenuBorderDefault, 1, arg0 + arg2, arg1 + 16, (arg3 - 32) / 16, 1, 270, image_blend, image_alpha);
    
    draw_sprite_ext(sMenuBorderDefault, 0, arg0, arg1 + arg3, 1, 1, 90, image_blend, image_alpha);
    
    if (((arg2 - 32) / 16) > 0)
        draw_sprite_ext(sMenuBorderDefault, 1, arg0 + 16, arg1 + arg3, -(arg2 - 32) / 16, 1, 180, image_blend, image_alpha);
    
    draw_set_color(c_white);
}
