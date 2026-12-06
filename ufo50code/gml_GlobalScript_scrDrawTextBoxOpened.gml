function scrDrawTextBoxOpened()
{
    text = instance_create_depth(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), 0, oTextBox);
    
    for (var i = 0; i < argument_count; i++)
        text.str[i] = argument[i];
    
    text.alarm[11] = -1;
    text.boxDiff = 168;
    text.currStr = 1;
    return text;
}
