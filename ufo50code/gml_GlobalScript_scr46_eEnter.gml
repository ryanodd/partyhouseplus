function scr46_eEnter(arg0, arg1)
{
    if (x < (camera_get_view_x(view_get_camera(0)) + 384))
    {
        if (round(speed * arg1) > arg0)
        {
            speed *= arg1;
            return 0;
        }
        else
        {
            speed = arg0;
            return 1;
        }
    }
    else
    {
        return 0;
    }
}
