if (dropFood)
{
    var obj = instance_create(x, y, o26__cFood);
    obj.val = val;
    
    with (obj)
    {
        if (x < (camera_get_view_x(view_get_camera(0)) + 24))
            x = camera_get_view_x(view_get_camera(0)) + 24;
        
        if (x > ((camera_get_view_x(view_get_camera(0)) + 384) - 24))
            x = (camera_get_view_x(view_get_camera(0)) + 384) - 24;
        
        if (y < (camera_get_view_y(view_get_camera(0)) + 24))
            y = camera_get_view_y(view_get_camera(0)) + 24;
        
        if (y > ((camera_get_view_y(view_get_camera(0)) + 216) - 24))
            y = (camera_get_view_y(view_get_camera(0)) + 216) - 24;
    }
}
