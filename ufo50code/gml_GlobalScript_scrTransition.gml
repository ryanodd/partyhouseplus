function scrTransition(arg0, arg1, arg2, arg3, arg4)
{
    var transitionObject = instance_create_depth(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), arg3, oTransition);
    
    with (transitionObject)
    {
        type = arg0;
        length = arg1;
        color = arg2;
        depth = arg3;
        reverse = arg4;
        
        if (reverse)
            time = length;
    }
}
