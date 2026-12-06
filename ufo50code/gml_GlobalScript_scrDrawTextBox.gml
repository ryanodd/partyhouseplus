function scrDrawTextBox()
{
    text = instance_create_depth(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), 0, oTextBox);
    
    for (var i = 0; i < argument_count; i++)
        text.str[i] = argument[i];
    
    return text;
}
