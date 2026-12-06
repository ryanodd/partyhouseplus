function scrDrawTextBoxEx()
{
    text = instance_create_depth(camera_get_view_x(view_get_camera(0)) + argument[0], camera_get_view_y(view_get_camera(0)) + argument[1], argument[4], oTextBox);
    text.xoff = argument[0];
    text.yoff = argument[1];
    text.width = argument[2];
    text.height = argument[3];
    text.depth = argument[4];
    
    for (var i = 5; i < argument_count; i++)
        text.str[i - 5] = argument[i];
    
    return text;
}
