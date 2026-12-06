function scrDrawTextBoxOpenedEx(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7)
{
    text = instance_create_depth(camera_get_view_x(view_get_camera(0)) + arg0, camera_get_view_y(view_get_camera(0)) + arg1, arg4, oTextBox);
    text.xoff = arg0;
    text.yoff = arg1;
    text.width = arg2;
    text.height = arg3;
    text.depth = arg4;
    text.str[0] = arg5;
    text.str[1] = arg6;
    text.str[2] = arg7;
    text.alarm[11] = -1;
    text.boxDiff = 168;
    text.currStr = 1;
    return text;
}
