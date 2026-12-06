if (scr09_CheckYAxis(y, other.y) && x < (camera_get_view_x(view_get_camera(0)) + 384 + 16))
{
    if (other.x < x)
        moveLeft = false;
    else
        moveLeft = true;
    
    event_user(0);
}
