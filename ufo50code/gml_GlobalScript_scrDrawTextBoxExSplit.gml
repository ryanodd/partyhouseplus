function scrDrawTextBoxExSplit()
{
    text = instance_create_depth(camera_get_view_x(view_get_camera(0)) + argument[0], camera_get_view_y(view_get_camera(0)) + argument[1], argument[4], oTextBox);
    text.xoff = argument[0];
    text.yoff = argument[1];
    text.width = argument[2];
    text.height = argument[3];
    text.depth = argument[4];
    text.str = string_line_breaks(argument[5], argument[6], argument[7]);
    return text;
}
