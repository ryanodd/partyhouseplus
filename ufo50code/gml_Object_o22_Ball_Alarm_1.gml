if (y > (camera_get_view_y(view_get_camera(0)) + HALF_COURT_Y))
{
    if (direction < 90 || direction > 270)
        direction = 89;
    else
        direction = 91;
}
else if (direction < 90 || direction > 270)
{
    direction = 271;
}
else
{
    direction = 269;
}

scr22_AIReact();
