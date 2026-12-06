if ((x + 16) > camera_get_view_x(view_get_camera(0)) || (x + 16) < (camera_get_view_x(view_get_camera(0)) + 384))
{
    repeat (3)
    {
        if (instance_number(o38_eeCoclet) < 8)
        {
            var _x = x + 16 + scrIRandomRange(-6, 6);
            var _y = y + 24 + scrIRandomRange(-12, 12);
            instance_create(_x, _y, o38_eeCoclet);
        }
    }
}
