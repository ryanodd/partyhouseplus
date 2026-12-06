function scrPrintValues()
{
    scrSetFont(global.fontDefault);
    draw_set_color(c_white);
    
    for (var i = 0; i < argument_count; i++)
        draw_text(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + (i * 8), string(argument[i]));
    
    return true;
}
