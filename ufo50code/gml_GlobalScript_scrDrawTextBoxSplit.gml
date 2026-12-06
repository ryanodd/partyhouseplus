function scrDrawTextBoxSplit(arg0)
{
    text = instance_create_depth(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), 0, oTextBox);
    scrDrawTextSplitString(arg0);
    return text;
}
