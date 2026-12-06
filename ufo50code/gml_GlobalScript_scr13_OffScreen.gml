function scr13_OffScreen(arg0)
{
    if (!verify(arg0))
        return true;
    
    if (bboxRight(arg0) < camera_get_view_x(view_get_camera(0)) || arg0.bbox_left > (camera_get_view_x(view_get_camera(0)) + 384) || bboxBottom(arg0) < camera_get_view_y(view_get_camera(0)) || arg0.bbox_top > (camera_get_view_y(view_get_camera(0)) + 216))
        return true;
    else
        return false;
}
